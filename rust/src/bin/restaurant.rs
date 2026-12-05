// A little restaurant simulation. Cooks and customers are threads that
// communicate only through channels. Customers place orders on a bounded
// queue (giving up if it stays full too long), cooks take orders off the
// queue, and each cooked meal is sent back on the customer's own channel.
// When every customer has gone home the queue closes and the cooks are fired.

use std::sync::mpsc::{channel, sync_channel, Receiver, Sender, SyncSender, TrySendError};
use std::sync::{Arc, Mutex};
use std::thread::{self, Builder, JoinHandle};
use std::time::{Duration, Instant};

const NUM_COOKS: usize = 3;
const NUM_CUSTOMERS: usize = 15;
const MEALS_PER_CUSTOMER: usize = 3;
const QUEUE_SIZE: usize = 5;

struct Order {
    meal: String,
    customer: String,
    cook: Option<String>,
    reply_to: Sender<Order>,
}

fn name() -> String {
    thread::current().name().unwrap_or("someone").to_string()
}

fn log(action: &str) {
    println!("{} {}", name(), action);
}

fn act(action: &str, millis: u64) {
    log(action);
    thread::sleep(Duration::from_millis(millis));
}

fn spawn_agent<F>(name: String, run: F) -> JoinHandle<()>
where
    F: FnOnce() + Send + 'static,
{
    Builder::new().name(name).spawn(run).expect("Could not create thread")
}

fn cook(queue: Arc<Mutex<Receiver<Order>>>) {
    loop {
        // Hold the lock only long enough to take one order off the queue
        let next = queue.lock().unwrap().recv();
        match next {
            Ok(mut order) => {
                act(&format!("cooking {} for {}", order.meal, order.customer), 12);
                order.cook = Some(name());
                let reply_to = order.reply_to.clone();
                reply_to.send(order).expect("Customer left without eating");
            }
            Err(_) => {
                log("got fired from the restaurant");
                return;
            }
        }
    }
}

fn place_order(order: Order, queue: &SyncSender<Order>, max_wait: Duration) -> bool {
    let start = Instant::now();
    let mut order = order;
    while start.elapsed() < max_wait {
        match queue.try_send(order) {
            Ok(()) => return true,
            Err(TrySendError::Full(returned)) => {
                order = returned;
                thread::sleep(Duration::from_millis(1));
            }
            Err(TrySendError::Disconnected(_)) => return false,
        }
    }
    false
}

fn customer(queue: SyncSender<Order>) {
    let (reply_to, meals) = channel();
    let mut meals_eaten = 0;
    while meals_eaten < MEALS_PER_CUSTOMER {
        let order = Order {
            meal: String::from("pancakes"),
            customer: name(),
            cook: None,
            reply_to: reply_to.clone(),
        };
        if place_order(order, &queue, Duration::from_millis(7)) {
            let meal: Order = meals.recv().expect("Restaurant closed");
            let cook = meal.cook.unwrap_or_default();
            act(&format!("eating {} cooked by {}", meal.meal, cook), 10);
            meals_eaten += 1;
        } else {
            act("can't place an order, may return later", 5);
        }
    }
    log("going home");
}

fn main() {
    let (order_tx, order_rx) = sync_channel(QUEUE_SIZE);
    let order_rx = Arc::new(Mutex::new(order_rx));

    let cooks: Vec<JoinHandle<()>> = (0..NUM_COOKS)
        .map(|i| {
            let queue = Arc::clone(&order_rx);
            spawn_agent(format!("Cook-{}", i), move || cook(queue))
        })
        .collect();

    let customers: Vec<JoinHandle<()>> = (0..NUM_CUSTOMERS)
        .map(|i| {
            let queue = order_tx.clone();
            spawn_agent(format!("Customer-{}", i), move || customer(queue))
        })
        .collect();

    for c in customers {
        c.join().unwrap();
    }

    // Everyone has gone home, so close the order queue; the cooks notice and quit
    drop(order_tx);
    for c in cooks {
        c.join().unwrap();
    }
}

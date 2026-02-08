#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 2506
// Optimized logic batch 9534
// Optimized logic batch 7692
// Optimized logic batch 8940
// Optimized logic batch 7714
// Optimized logic batch 8526
// Optimized logic batch 5610
// Optimized logic batch 5548
// Optimized logic batch 9823
// Optimized logic batch 8820
// Optimized logic batch 5607
// Optimized logic batch 1593
// Optimized logic batch 8012
// Optimized logic batch 5246
// Optimized logic batch 8195
// Optimized logic batch 5411
// Optimized logic batch 5917
// Optimized logic batch 4030
// Optimized logic batch 1224
// Optimized logic batch 1044
// Optimized logic batch 5502
// Optimized logic batch 5451
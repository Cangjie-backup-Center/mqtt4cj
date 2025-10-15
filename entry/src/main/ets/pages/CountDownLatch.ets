export class CountDownLatch {
  private count: number;
  private resolveCallback?: () => void; // 用于Promise的resolve

  constructor(count: number) {
    if (count <= 0) {
      throw new Error("Count must be positive");
    }
    this.count = count;
  }

  // 倒计时（任务完成时调用）
  public countDown(): void {
    if (this.count <= 0) {
      return;
    }
    this.count--;
    if (this.count === 0 && this.resolveCallback) {
      this.resolveCallback();
    }
  }

  // 等待计数器归零（返回Promise）
  public await(): Promise<void> {
    return new Promise<void>((resolve) => {
      if (this.count === 0) {
        resolve(); // 如果已经归零，立即resolve
      } else {
        this.resolveCallback = resolve; // 否则保存resolve，等待countDown调用
      }
    });
  }

  // 获取当前计数（可选）
  public getCount(): number {
    return this.count;
  }
}

export function test(): void {
  // 创建计数器（等待3个任务完成）
  const latch = new CountDownLatch(3);

  // 模拟异步任务
  let simulateTask = (id: number, latch: CountDownLatch) => {
    setTimeout(() => {
      console.log(`Task ${id} completed`);
      latch.countDown(); // 任务完成，倒计时减1
    }, Math.random() * 1000); // 随机延迟
  }

  // 启动3个任务
  simulateTask(1, latch);
  simulateTask(2, latch);
  simulateTask(3, latch);

  // 等待所有任务完成
  latch.await().then(() => {
    console.log("All tasks completed!");
  });

  // 输出示例：
  // Task 2 completed
  // Task 1 completed
  // Task 3 completed
  // All tasks completed!
}
# Lab Exercise: JMeter Performance Testing & Flutter Widget Testing

## Student Information

* **Course:** Automated Software Testing
* **Lab:** JMeter and Flutter Widget Testing
* **Student:** Huoth Sitha

---

# Exercise A – JMeter Performance Testing

## Objective

The objective of this exercise is to create and execute a JMeter test plan that simulates multiple users accessing a public API endpoint. The test verifies the correctness of responses and measures performance metrics.

## Configuration

### Thread Group

| Setting         | Value      |
| --------------- | ---------- |
| Number of Users | 50         |
| Ramp-Up Period  | 30 Seconds |
| Loop Count      | 1          |

### HTTP Request

| Setting  | Value                        |
| -------- | ---------------------------- |
| Protocol | HTTPS                        |
| Domain   | jsonplaceholder.typicode.com |
| Method   | GET                          |
| Path     | /posts                       |

### Response Assertion

* Field to Test: Response Code
* Expected Value: 200

### Listener

* Summary Report

## Headless Execution

```bash
jmeter -n -t plan.jmx -l results2.jtl
```

## Running Result

### Exercise A - JMeter Performance Testing

The test was executed successfully in headless mode.

```text
Started: 50
Finished: 50
Error Rate: 0.00%
Average Response Time: 214 ms
Min Response Time: 153 ms
Max Response Time: 622 ms
```

#### Screenshot

![Exercise A](./image/Exercise1.png)

---

# Exercise B – Flutter Widget Testing

## Objective

The objective of this exercise is to create a simple Flutter counter application and verify its functionality using widget testing.

## Test Cases

### Increment Test

1. Verify the initial counter value is 0.
2. Tap the increment button.
3. Verify the counter value becomes 1.

### Decrement Test

1. Verify the current counter value is 1.
2. Tap the decrement button.
3. Verify the counter value returns to 0.

## Execute Test

```bash
flutter test
```

## Running Result

### Exercise B - Flutter Widget Testing

The widget test was executed successfully.

```text
All tests passed!
```

#### Screenshot

![Exercise B](./image/Exercise2.png)

---

# Conclusion

This lab demonstrates:

* Performance testing using Apache JMeter
* Response validation using assertions
* Headless execution of JMeter test plans
* Flutter widget testing
* Automated UI verification using the Flutter Test Framework

Both exercises were completed successfully and produced the expected results.

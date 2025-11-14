# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Summary

In this lab we learned how to implement synchronous modulo and ripple counters. 

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
It is because Hz are at the high point twice per one Hz.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
It uses t_flipflop which for the first cycle, toggles everything to 1.

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
It would be 10 bits wide as log2(1,000) rounded up is 10.
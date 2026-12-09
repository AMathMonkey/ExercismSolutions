class EmptyBufferException extends Exception {}
class FullBufferException extends Exception {}

class CircularBuffer {
    int[] values
    int head = 0
    int insert = 0

    CircularBuffer(int capacity) {
        values = new int[capacity]
        clear()
    }

    def clear() {
        Arrays.fill(values, -1)
    }

    def read() {
        if (values.length < 1 || values[head] == -1) throw new EmptyBufferException()
        def result = values[head]
        values[head] = -1
        if (++head == values.length) head = 0
        result
    }

    def write(int item) {
        if (values.length < 1 || values[insert] != -1) throw new FullBufferException()
        values[insert] = item
        if (++insert == values.length) insert = 0
    }

    def overwrite(int item) {
        if (values.length < 1) throw new FullBufferException()
        if (values[insert] != -1 && ++head == values.length) head = 0
        values[insert] = item
        if (++insert == values.length) insert = 0
    }
}

import kotlin.collections.ArrayDeque

class EmptyBufferException: Exception("Empty buffer")
class BufferFullException: Exception("Buffer full")

class CircularBuffer<T>(val size: Int) {
    val buffer = ArrayDeque<T>()

    fun read(): T {
        if (buffer.isEmpty()) throw EmptyBufferException()
        return buffer.removeFirst()
    }

    fun write(value: T) {
        if (buffer.size == size) throw BufferFullException()
        buffer.addLast(value)
    }

    fun overwrite(value: T) {
        if (buffer.size == size) buffer.removeFirst()
        buffer.addLast(value)
    }

    fun clear() {
        buffer.clear()
    }
}
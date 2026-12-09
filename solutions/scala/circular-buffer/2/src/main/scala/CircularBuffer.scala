class EmptyBufferException() extends Exception {}
class FullBufferException() extends Exception {}

class CircularBuffer(val capacity: Int) {
  val values = new scala.collection.mutable.Queue[Int](capacity)
  
  def write(value: Int) = {
    if (values.length == capacity) throw new FullBufferException
    values.enqueue(value)
  }

  def read(): Int = {
    if (values.isEmpty) throw new EmptyBufferException
    values.dequeue()
  }

  def overwrite(value: Int) = {
    if (capacity < 1) throw new FullBufferException
    if (values.length == capacity) values.dequeue()
    values.enqueue(value)
  }

  def clear() = values.clear()
}
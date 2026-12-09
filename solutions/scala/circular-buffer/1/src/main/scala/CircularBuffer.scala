class EmptyBufferException() extends Exception {}

class FullBufferException() extends Exception {}

class CircularBuffer(val capacity: Int) {
  var values = Array.fill(capacity)(-1)
  var head = 0
  var insert = 0
  
  def write(value: Int) = {
    if (capacity < 1 || values(insert) != -1) throw new FullBufferException
    values(insert) = value
    insert = (insert + 1) % capacity
  }

  def read(): Int = {
    if (capacity < 1 || values(head) == -1) throw new EmptyBufferException
    val result = values(head)
    values(head) = -1
    head = (head + 1) % capacity
    result
  }

  def overwrite(value: Int) = {
    if (capacity < 1) throw new FullBufferException
    if (values(insert) != -1) head = (head + 1) % capacity
    values(insert) = value
    insert = (insert + 1) % capacity
  }

  def clear() = {
    values = Array.fill(capacity)(-1)
  }
}
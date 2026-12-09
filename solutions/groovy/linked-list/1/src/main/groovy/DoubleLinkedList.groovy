class DoubleLinkedList<T> {

    static class Node<T> {
        Node prev
        Node next
        T value
    }

    Node head = null
    Node tail = null

    void push(T value) {
        def node = [value: value] as Node
        if (tail == null) head = (tail = node)
        else {
            node.prev = tail
            tail.next = node
            tail = node
        }
    }

    T pop() {
        def ret = tail.value
        tail = tail.prev
        if (tail == null) head = null
        else tail.next = null
        ret
    }

    T shift() {
        def ret = head.value
        head = head.next
        if (head == null) tail = null
        else head.prev = null
        ret
    }

    void unshift(T value) {
        def node = [value: value] as Node
        if (head == null) head = (tail = node)
        else {
            node.next = head
            head.prev = node
            head = node
        }
    }

}

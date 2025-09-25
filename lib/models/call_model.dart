enum CallType {
  incoming,
  outgoing,
  missed,
}

class CallEntry {
  final CallType type;
  final String time;
  CallEntry({required this.type, required this.time});
} 
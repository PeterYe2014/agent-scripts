# FAQ - LLM & Agent Usage

Common questions and issues when working with LLMs and AI agents.

## Memory Issues

### Q: Why do I get OOM (Out of Memory) errors when running huge tasks?

**A:** When running large tasks (e.g., processing large files, long conversations, or complex agent workflows), 2GB RAM is often insufficient. The model context and processing can quickly consume available memory.

**Solutions:**
- Increase available RAM to at least 4GB or more
- Break large tasks into smaller chunks
- Use streaming responses instead of buffering full responses
- Reduce `max_tokens` to limit output size
- Process files in batches rather than all at once

**Error example:**
```
OOM (Out of Memory) error
```
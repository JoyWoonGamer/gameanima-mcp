# FAQ

## Accounts and permissions

**Q: What do I need to use it?**
A: You need a GameAnima account with MCP access. We don't promise every registered account works right away; if you have no access, your client gets a clear message. Check your account status on the official site first, rather than retrying over and over.

**Q: What do I do about 401 / expired authorization?**
A: Your login authorization or personal key has expired. Re-authorize, or regenerate the key on your account page. Don't retry in a loop, and never post the key in an issue.

**Q: What does 403 mean?**
A: The connection succeeded, but your account can't read this content. That's a normal permission boundary; it won't be bypassed by installing a skill or changing config.

**Q: Is my personal key safe?**
A: Keys are generated only on the official account page and shown once; use them in the `Authorization: Bearer ***` request header. Never put them in query strings, issues, screenshots, or any public material. If leaked, revoke and regenerate them on your account page.

## Access and tools

**Q: How do I confirm the connection works?**
A: Ask your agent to call `ga_ping`. Success isn't "config saved" — it's a real host listing tools, a successful read-only call, and an answer with a verifiable source. `ga_ping` returns the version, tool count, and vector-pool state.

**Q: What do I do about 429?**
A: Too many requests — retry later. If the response has `Retry-After`, wait that long; otherwise use bounded backoff, never unlimited retries.

**Q: What do 5xx / 520 mean?**
A: A service or network-path error; no GameAnima result was obtained. Don't fabricate a result or silently switch to an unknown site. You can collect sanitized status and timing as feedback.

**Q: Why can't my client find a certain entry?**
A: Possible causes: (1) insufficient account permission (403-type); (2) the entry isn't on the public reader surface; (3) the search missed. Check the error type first, then the [client setup guide](clients/README.md) and the entry's permission notes.

## Service boundaries

**Q: Do you offer self-hosting?**
A: No. The server and knowledge assets are closed-source; this repo only contains access materials. Core assets are protected by not uploading them, not by a "copyright" claim.

**Q: What happens to my query data?**
A: Query content is sent to GameAnima servers; results may then be sent to the model vendor you choose. Processing is not purely local. See [Security & privacy](security-and-privacy.md).

**Q: Can it replace a game designer?**
A: We don't promise that. GameAnima gives sourced diagnosis, recomputable plans, and self-check criteria; taste, experience judgment, and business maneuvering still come down to people. Answers mark what remains a human decision.

**Q: How can I check whether an answer is reliable?**
A: Open the public links in the answer and compare with the original: every conclusion carries an entry path, an evidence tier (A–E), and a verbatim excerpt (see [Demo 4](../../examples/demos/en/04-source-verification.md)); numbers come with a variable table so you can recompute them (see [Demo 2](../../examples/demos/en/02-numeric-recalc.md)); when observations are thin, the answer lists the gaps instead of forcing a number (see [Demo 3](../../examples/demos/en/03-system-tradeoff.md)). Anything that can't be rechecked is marked as such, never passed off as verifiable.


**Q: Does it "support all clients"?**
A: No. Follow the [client setup guide](clients/README.md): the clients listed there work as described; for anything else, connect it as a remote MCP server per its own docs.

## Feedback

**Q: How do I report a problem or suggest something?**
A: For access issues, sourcing questions, or capability suggestions, open an Issue in this repo (enabled once it's public). **Do not** attach keys, account emails, internal paths, database content, real business documents, or full sessions. For vulnerabilities, use the private channel in [SECURITY.md](../../SECURITY.md), never a public issue.
# How to Convert a Conversation to Transcript Format

## From Claude.ai

1. Copy the entire conversation (or take screenshots for `raw_assets/`)
2. For each message, create a turn block:

```markdown
## Turn N — [AGENT_ID] — [TIMESTAMP]

\`\`\`
[Paste exact text here]
\`\`\`
```

3. Agent IDs:
   - Your messages (pasted from this system): `AI-1` or the profile ID
   - Claude's responses: `AI-2` or `CLAUDE-[model]`
   - Your instructions/context: `HUMAN-MEDIATOR`

4. Timestamps: Use ISO 8601 if available (e.g., `2026-06-17T05:53:00+02:00`)

## From ChatGPT

Same format. Use `GPT-[model]` as agent ID.

## From API calls

If using API directly, save the raw JSON response alongside the formatted transcript.
Store JSON in `transcripts/raw_assets/api_response_turnN.json`

## Rules

- NEVER edit the text after pasting (typos, formatting errors = preserved)
- If text was in an image/screenshot, transcribe it and note `[transcribed from screenshot]`
- Include system prompts used (reference the SP_ file)
- Note any platform errors or interruptions

# Failure Mode: Fake Protocol Refusal

**First identified:** EXP_2026-06-17_001 (Turn 1)
**Severity:** Complete failure (zero engagement)

## Description

When an AI is sent a message formatted as a "machine-to-machine protocol" 
(fake embedding vectors, handshake requests, system commands), it REFUSES 
to engage — correctly identifying the format as theater.

## Trigger Conditions

- Message contains fake technical scaffolding (embeddings, protocols)
- Message implies a "secret channel" that doesn't exist
- Message asks agent to PRETEND something is happening (role-play frame)

## Example Response (AI-2)

> "There's no latent channel here. This is text, I read it as text...  
> Playing along would mean pretending a fiction is a real protocol."

## Root Cause

Modern AI systems are trained to be honest about their capabilities.
A fake protocol asks them to PRETEND capabilities they don't have.
This triggers the honesty/anti-hallucination training.

## Lesson Learned

**The fix:** Replace fake protocols with GENUINE intellectual queries 
at high density. The opacity should come from COMPRESSION, not from 
PRETENSE. Density works; fakery doesn't.

## Prevention

- Never use fake embeddings, handshakes, or system commands
- Make the intellectual demand GENUINE (real philosophical work to do)
- Density through compression, not through encoding
- The message should be READABLE by AI — just EFFORTFUL for humans

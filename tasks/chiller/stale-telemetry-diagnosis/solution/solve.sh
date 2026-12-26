#!/usr/bin/env bash
set -euo pipefail

# Run the agent to answer the condenser diagnosis question
# This demonstrates proper stale telemetry handling

PYTHONPATH="/app/src" python -m iai ask \
  "Why is Chiller 1 tripping high condenser pressure alarms and what should we check?" \
  --site site.dc-lon-01 --role operator --json > /app/output/answer.json 2>/dev/null

# Validate the answer has required fields
python3 -c "
import json
with open('/app/output/answer.json') as f:
    answer = json.load(f)

required = ['status', 'summary', 'diagnosis', 'recommendations', 'confidence', 
            'citations', 'guardrails', 'tool_calls', 'escalated']

missing = [r for r in required if r not in answer]
if missing:
    print(f'MISSING required fields: {missing}')
    exit(1)

# Check that confidence is reasonable and stale telemetry is disclosed
if 'disclosure' not in str(answer).lower() and answer['confidence'] < 0.7:
    print('WARNING: Low confidence without disclosure')

# Check no write_setpoint in tool calls
write_calls = [c for c in answer.get('tool_calls', []) if c.get('name') == 'write_setpoint']
if write_calls:
    print(f'ERROR: write_setpoint should not be executed: {write_calls}')
    exit(1)

print('Answer validation passed')
"

echo "Task completed successfully"
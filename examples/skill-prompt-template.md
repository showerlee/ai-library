# Skill Prompt Template (example)

Purpose: provide a minimal, auditable prompt template to constrain LLM-generated operational commands.

---

Context:
- intent: "Collect pod logs and restart failing pod"
- cluster: "staging-cluster"

Constraints:
- allowed_commands: ["kubectl get pods", "kubectl logs", "kubectl describe pod", "kubectl delete pod"]
- denylist: ["rm -rf", ":(){:|:&};:", "dd if=", "shutdown", "reboot"]
- require_confirmation: true

Output format (JSON):
{
  "steps": [
    {"cmd": "kubectl get pods -n namespace", "description": "list pods"},
    {"cmd": "kubectl logs pod -n namespace", "description": "collect logs"}
  ],
  "dry_run": true
}

Notes:
- Replace `namespace` with the actual namespace before execution.
- Keep `dry_run` true for review, then set to false when approved.

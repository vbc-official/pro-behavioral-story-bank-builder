#!/usr/bin/env python3
"""Python runner and input validator for pro-behavioral-story-bank-builder."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "479",
  "slug": "pro-behavioral-story-bank-builder",
  "title": "Building a Reusable STAR Behavioral Interview Story Bank",
  "description": "Constructs a versatile, high-impact behavioral interview story bank using the STAR+L framework so candidates can answer leadership, conflict, and failure questions authentically.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Career History & Key Projects",
      "detail": "Summary of 5-8 notable projects, incidents, launches, or team challenges from the past 3-5 years."
    },
    {
      "field": "Target Role & Seniority",
      "detail": "Role title and level to calibrate expected scope (individual execution vs. cross-team influence)."
    },
    {
      "field": "Target Company Values (Optional)",
      "detail": "Specific leadership principles or competencies emphasized by the target employer."
    },
    {
      "field": "Challenging Themes",
      "detail": "Specific question types the candidate struggles with (e.g., conflict with a manager, missed deadline, ambiguity)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Select 6-8 High-Leverage Anchor Stories",
      "actions": [
        "Audit career history to pick diverse situations covering: Big Win, Major Failure, Conflict/Disagreement, Ambiguity, Tight Deadline, and Mentorship/Influence.",
        "Ensure at least half of the stories come from the most recent 2-3 years."
      ]
    },
    {
      "stepTitle": "Draft Each Story in STAR+L Format",
      "actions": [
        "Write concise Situation and Task context (2-3 sentences max) establishing stakes and constraints.",
        "Detail 3-4 concrete personal Actions explaining why you chose that path over alternatives.",
        "Quantify the Result and add a sharp Learning/Takeaway showing growth."
      ]
    },
    {
      "stepTitle": "Build the Story-to-Competency Matrix",
      "actions": [
        "Map each anchor story to 3-4 common behavioral competencies (Ownership, Collaboration, Customer Focus, Adaptability).",
        "Identify any competency gaps where a new story needs to be recalled and drafted."
      ]
    },
    {
      "stepTitle": "Compress for Spoken Delivery & Follow-Up Probes",
      "actions": [
        "Trim each story to a 90-second headline version plus deeper detail bullets ready for interviewer follow-up questions.",
        "Prepare 'What would you do differently today?' answers for every story."
      ]
    },
    {
      "stepTitle": "Run Rehearsal & Anti-Ramble Checks",
      "actions": [
        "Test each story aloud with a 2.5-minute timer to verify natural pacing and clear signposting.",
        "Eliminate jargon or internal acronyms that an outside interviewer would not understand."
      ]
    }
  ],
  "rules": [
    "STAR+L Pacing Formula: Situation (10%) + Task (10%) + Action (55%) + Result (15%) + Learning (10%).",
    "6-Story Minimum Coverage: 1) Proud Achievement, 2) Costly Mistake/Failure, 3) Peer/Stakeholder Conflict, 4) High Ambiguity, 5) Tight Deadline/Trade-off, 6) Influence Without Authority.",
    "Active Pronoun Rule: Replace 'We decided' with 'I proposed X, aligned with Y, and executed Z' wherever accurate."
  ],
  "pitfalls": [
    "Spending 2 minutes explaining background architecture before getting to what you actually did.",
    "Giving a fake-humble failure story ('I worked too hard') instead of a real mistake with real lessons.",
    "Using the exact same story three times in a single interview loop.",
    "Reading scripts verbatim instead of speaking from 4-5 memorized bullet anchors."
  ],
  "checklist": [
    "6-8 complete STAR+L stories formatted for quick pre-interview review.",
    "Story-to-Competency mapping matrix covering major behavioral themes.",
    "90-second spoken summary hooks and anticipated follow-up probe responses.",
    "List of 5 thoughtful reverse-interview questions to ask hiring managers."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())

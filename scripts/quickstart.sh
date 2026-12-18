#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="479"
SKILL_SLUG="pro-behavioral-story-bank-builder"
REPO_URL="https://github.com/vbc-official/pro-behavioral-story-bank-builder.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Career History & Key Projects" "Summary of 5-8 notable projects, incidents, launches, or team challenges from the past 3-5 years."
  printf '  - %s: %s\n' "Target Role & Seniority" "Role title and level to calibrate expected scope (individual execution vs. cross-team influence)."
  printf '  - %s: %s\n' "Target Company Values (Optional)" "Specific leadership principles or competencies emphasized by the target employer."
  printf '  - %s: %s\n' "Challenging Themes" "Specific question types the candidate struggles with (e.g., conflict with a manager, missed deadline, ambiguity)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 6-8 complete STAR+L stories formatted for quick pre-interview review."
  printf '%s\n' "2. [ ] Story-to-Competency mapping matrix covering major behavioral themes."
  printf '%s\n' "3. [ ] 90-second spoken summary hooks and anticipated follow-up probe responses."
  printf '%s\n' "4. [ ] List of 5 thoughtful reverse-interview questions to ask hiring managers."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Select 6-8 High-Leverage Anchor Stories"
  printf '   - %s\n' "Audit career history to pick diverse situations covering: Big Win, Major Failure, Conflict/Disagreement, Ambiguity, Tight Deadline, and Mentorship/Influence."
  printf '   - %s\n' "Ensure at least half of the stories come from the most recent 2-3 years."
  printf '%s\n' "2. Draft Each Story in STAR+L Format"
  printf '   - %s\n' "Write concise Situation and Task context (2-3 sentences max) establishing stakes and constraints."
  printf '   - %s\n' "Detail 3-4 concrete personal Actions explaining why you chose that path over alternatives."
  printf '   - %s\n' "Quantify the Result and add a sharp Learning/Takeaway showing growth."
  printf '%s\n' "3. Build the Story-to-Competency Matrix"
  printf '   - %s\n' "Map each anchor story to 3-4 common behavioral competencies (Ownership, Collaboration, Customer Focus, Adaptability)."
  printf '   - %s\n' "Identify any competency gaps where a new story needs to be recalled and drafted."
  printf '%s\n' "4. Compress for Spoken Delivery & Follow-Up Probes"
  printf '   - %s\n' "Trim each story to a 90-second headline version plus deeper detail bullets ready for interviewer follow-up questions."
  printf '   - %s\n' "Prepare 'What would you do differently today?' answers for every story."
  printf '%s\n' "5. Run Rehearsal & Anti-Ramble Checks"
  printf '   - %s\n' "Test each story aloud with a 2.5-minute timer to verify natural pacing and clear signposting."
  printf '   - %s\n' "Eliminate jargon or internal acronyms that an outside interviewer would not understand."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "STAR+L Pacing Formula: Situation (10%) + Task (10%) + Action (55%) + Result (15%) + Learning (10%)."
  printf '  * %s\n' "6-Story Minimum Coverage: 1) Proud Achievement, 2) Costly Mistake/Failure, 3) Peer/Stakeholder Conflict, 4) High Ambiguity, 5) Tight Deadline/Trade-off, 6) Influence Without Authority."
  printf '  * %s\n' "Active Pronoun Rule: Replace 'We decided' with 'I proposed X, aligned with Y, and executed Z' wherever accurate."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac

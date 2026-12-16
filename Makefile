# Assemble the BMad module forms from their canonical single sources.
#
# Single sources of truth (committed):
#   - arc42 capability + knowledge files:
#       plugins/arc42-documentation/skills/arc42-documentation/references/
#   - shared BMad install-time scripts (identical across every module):
#       bmad/_shared/scripts/
#
# Generated targets (committed, assembled here):
#   - BMad v6 agents: references/ and scripts/ inside each bmad/<module>/agent-*/
#   - BMad v7 modules: references/ inside skills/arc42-documentation-architect/agent-*/
# Run `make build` after changing a single source, and commit the result.

ARC42_BMAD := bmad/arc42-documentation-architect/agent-arc42-documentation-architect
ARC42_V7   := skills/arc42-documentation-architect/agent-arc42-documentation-architect
MUSIC_BMAD := bmad/music-domain-expert/agent-music-domain-expert

.PHONY: build clean

# Build is a single dependency-free Node script (tools/build.mjs), shared with
# the npm `prepare` lifecycle so a GitHub clone-install assembles itself.
build:
	node tools/build.mjs

clean:
	rm -rf "$(ARC42_BMAD)/references" "$(ARC42_BMAD)/scripts" "$(MUSIC_BMAD)/scripts" "$(ARC42_V7)/references"
	@echo ">> cleaned generated BMad artifacts"

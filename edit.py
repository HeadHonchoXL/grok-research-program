p='/workspace/hh-builds/fixture-dispatch-unbuilt-case/scripts/hn-watch-notify.sh'
s=open(p).read()
old='''      built_receipt="$(grep -o 'build/receipts/[^BQ) ]*\.md' <<<"$built_line" | head -1 || true)"
'''.replace('BQ',chr(96))
assert old in s
new=old+'''      # fixture-dispatch-unbuilt-case: SEEN_AGAIN_FORCE_UNBUILT=1 ignores the checked line so the unbuilt branch
      # (seen-again webhook + bump) can be proven end to end on a built fixture like hn-109.
      if [ -n "$built_line" ] && [ "${SEEN_AGAIN_FORCE_UNBUILT:-}" = "1" ]; then
        echo "seen-again: SEEN_AGAIN_FORCE_UNBUILT=1, treating #$existing as unbuilt (checked line ignored)"
        built_line=""; built_receipt=""
      fi
'''
s=s.replace(old,new,1); open(p,'w').write(s)
p='/workspace/hh-builds/fixture-dispatch-unbuilt-case/.github/workflows/hn-frontpage.yml'
s=open(p).read()
old='''        type: string
        default: ""
  workflow_call:'''
assert old in s
s=s.replace(old,'''        type: string
        default: ""
      force_unbuilt:
        description: "With a fixture: treat a built Look at: issue as unbuilt (SEEN_AGAIN_FORCE_UNBUILT=1) to prove the seen-again webhook 200 path"
        type: boolean
        default: false
  workflow_call:''',1)
old="          NOTIFY_SKIP_COMMENT: ${{ inputs.fixture != '' && 'true' || 'false' }}\n"
assert old in s
s=s.replace(old,old+"          SEEN_AGAIN_FORCE_UNBUILT: ${{ inputs.force_unbuilt && '1' || '' }}\n",1)
open(p,'w').write(s)
p='/workspace/hh-builds/fixture-dispatch-unbuilt-case/scripts/fixture-dispatch-check.sh'
s=open(p).read()
old='gh workflow run hn-frontpage.yml --ref "$REF" -f fixture="$FIXTURE" || { echo "dispatch failed"; exit 1; }'
assert old in s
s=s.replace(old,'''extra=()
# fixture-dispatch-unbuilt-case: FORCE_UNBUILT=1 dispatches with force_unbuilt=true (built issue treated as unbuilt)
if [ "${FORCE_UNBUILT:-}" = "1" ]; then extra=(-f force_unbuilt=true); echo "force_unbuilt=true"; fi
gh workflow run hn-frontpage.yml --ref "$REF" -f fixture="$FIXTURE" "${extra[@]}" || { echo "dispatch failed"; exit 1; }''',1)
s=s.replace('| $url | $concl |','${FORCE_UNBUILT:+ (force_unbuilt)} | $url | $concl |',1)
open(p,'w').write(s)
p='/workspace/hh-builds/fixture-dispatch-unbuilt-case/.github/workflows/build-ci.yml'
s=open(p).read()
old='''        run: bash scripts/fixture-dispatch-check.sh tests/fixtures/hn-109.json
'''
assert old in s
s=s.replace(old,old+'''      - name: Dispatch hn-frontpage on hn-109 forced unbuilt and check the seen-again webhook 200 line
        # fixture-dispatch-unbuilt-case: the other branch (unbuilt Look at: issue wakes the builder)
        if: steps.gate.outputs.run == 'true'
        env:
          GH_TOKEN: ${{ github.token }}
          FIXTURE_REF: ${{ github.ref_name }}
          FORCE_UNBUILT: "1"
        run: bash scripts/fixture-dispatch-check.sh tests/fixtures/hn-109.json "seen-again webhook HTTP status: 200"
''',1)
open(p,'w').write(s)
print("ok")

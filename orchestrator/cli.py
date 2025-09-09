# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: orchestrator/cli.py
# Version: 2.4
# Date: 2025-09-07
# ============================================================
import argparse, sys
from core import CLOUDS, STACKS, ENVS, detected_clouds, orchestrate, run_pipeline
from migration import MigrationWizard

def main():
    parser = argparse.ArgumentParser(description="Multicloud Orchestrator")
    parser.add_argument("--provider", choices=CLOUDS, help="Cloud provider")
    parser.add_argument("--env", choices=ENVS, default="dev")
    parser.add_argument("--stack", help="Stack to run")
    parser.add_argument("--input", help="Path to JSON with inputs for non-interactive mode")
    parser.add_argument("--migrate", action="store_true", help="Run auto-detected cloud migration flow (default when no stack is provided)")
    parser.add_argument("--pipeline", action="store_true", help="Run the full provider pipeline")
    parser.add_argument("--extras", action="store_true", help="Enable guided extras after each step")
    parser.add_argument("--no-run", action="store_true", help="Do not run apply, only write tfvars")
    args = parser.parse_args()

    available = detected_clouds()
    if not args.provider:
        if available:
            print(f"Detected active clouds: {', '.join(available)}")
        else:
            print("No active cloud logins detected. You can proceed, but applies may fail.")
        args.provider = (available[0] if available else "aws")
        print(f"Defaulting provider: {args.provider}")

    if not args.stack:
        print(f"Stacks for {args.provider}: {', '.join(STACKS[args.provider])}")
        args.stack = input("Choose stack> ").strip()

    if not args.pipeline and args.stack not in STACKS[args.provider]:
        print(f"Unsupported stack {args.stack} for {args.provider}")
        return 2

    if args.pipeline:
        return run_pipeline(args.provider, args.env, with_extras=args.extras)
    if args.migrate or not args.stack:
        wiz = MigrationWizard()
        wiz.run(auto_apply=(not args.no_run))
        return 0
    return orchestrate(args.provider, args.env, args.stack, non_interactive=bool(args.input), input_json=args.input, auto_run=(not args.no_run), with_extras=args.extras)
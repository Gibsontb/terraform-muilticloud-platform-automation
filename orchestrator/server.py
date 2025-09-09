# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: orchestrator/server.py
# Version: 3.4
# Date: 2025-09-02
# ============================================================
import os, json
from flask import Flask, render_template_string, request, redirect, url_for
from core import CLOUDS, STACKS, ENVS, detected_clouds, orchestrate

TEMPLATE = '''
<!doctype html>
<html>
<head><meta charset="utf-8"><title>Multicloud Orchestrator</title>
<style>body{font-family:system-ui,Segoe UI,Arial;margin:2rem;max-width:900px}label{display:block;margin:.6rem 0 .2rem}.row{display:flex;gap:1rem}input,select,textarea{width:100%;padding:.4rem}button{padding:.6rem 1rem}</style>
</head>
<body>
  <h1>Multicloud Orchestrator</h1>
  <form method="post">
    <div class="row">
      <div style="flex:1">
        <label>Provider</label>
        <select name="provider">
          {% for c in clouds %}<option value="{{c}}" {% if c==provider %}selected{% endif %}>{{c}}</option>{% endfor %}
        </select>
      </div>
      <div style="flex:1">
        <label>Environment</label>
        <select name="env">{% for e in envs %}<option value="{{e}}">{{e}}</option>{% endfor %}</select>
      </div>
      <div style="flex:1">
        <label>Stack</label>
        <select name="stack">{% for s in stacks %}<option value="{{s}}">{{s}}</option>{% endfor %}</select>
      </div>
    </div>
    <label>Inputs (JSON map)</label>
    <textarea name="inputs" rows="10" placeholder='{"name":"lz-aws", "region":"us-east-1"}'></textarea>
    <div style="margin-top:1rem">
      <label><input type="checkbox" name="pipeline"> Run pipeline</label> &nbsp; <label><input type="checkbox" name="extras"> Guided extras</label> &nbsp; <button type="submit">Run</button>
    </div>
  </form>
  {% if message %}<pre>{{message}}</pre>{% endif %}
</body>
</html>
'''

app = Flask(__name__)

@app.route("/", methods=["GET","POST"])
def index():
    clouds = CLOUDS
    detected = detected_clouds()
    provider = detected[0] if detected else "aws"
    stacks = STACKS[provider]
    msg = None
    if request.method == "POST":
        provider = request.form.get("provider") or provider
        env = request.form.get("env") or "dev"
        stack = request.form.get("stack") or stacks[0]
        raw = request.form.get("inputs") or "{}"
        try:
            inputs = json.loads(raw) if raw.strip() else {}
        except Exception as e:
            msg = f"Invalid JSON: {e}"
            return render_template_string(TEMPLATE, clouds=clouds, envs=ENVS, stacks=STACKS[provider], provider=provider, message=msg)
        # orchestrate without interactive survey
        try:
            pipeline = request.form.get('pipeline') == 'on'
            extras = request.form.get('extras') == 'on'
            if pipeline:
                run_pipeline(provider, env, with_extras=extras)
            else:
                orchestrate(provider, env, stack, non_interactive=True, input_json=None, auto_run=True, with_extras=extras)
            # We need to write tfvars ourselves since orchestrate can't ingest dict directly
            from core import write_tfvars
            write_tfvars(provider, stack, inputs)
            msg = f"Submitted {provider}/{env}/{stack}. Check terminal where server is running for progress."
        except Exception as e:
            msg = f"Error: {e}"
    return render_template_string(TEMPLATE, clouds=clouds, envs=ENVS, stacks=STACKS[provider], provider=provider, message=msg)

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5080, debug=True)
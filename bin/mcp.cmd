@echo off
REM ============================================================
REM Author: TGibson
REM File: bin\mcp.cmd
REM Repo: multicloud-terraform-platform
REM Version: 0.7.0
REM Date: %DATE%
REM ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0mcp.ps1" %*
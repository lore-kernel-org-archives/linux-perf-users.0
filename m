Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671331;
	b=zrtBFPt7xpWEEJwcKIkTEREVHTUW5URmwzZV/5XQD51uWcjg6wdNIvjEVo+w+mCq1Kh3
	 gAZKcqNaD6HkEUj3ouNzNRCCChP5fi2V7ophYugVHUsM3oCXs709ZuyxvbpnV0zQ+T0wz
	 m1jH8b248Q0LFLfAqiuR2yG+N01+5kbmQThnmxM4LBn3FTiEUkNHR3JJRDNrw9YCuGFM/
	 tQJUbSVuZWpnerdipkspepq3unMeL/+viX8Cc+nJ3NHGC6RG537P936r5UYwTA5s9Wz/H
	 3Cxy1vk+cYKJ9kjZ3E+6rdtq3jLvh27wN7Q2iy1/lB+aigBWgg2w1DMHopPCRFnAuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6N9F68c/FsZyJOJvJx/gk0kOUaiVmMiiNQtu3ZjQ+j8=;
	b=ItzlR0aPS4MRt1GcRgq69Znm3/Muoid9ev2akubdOccXNFqgY1auNw4Cxz9a3TWljU2M
	 zFkvw+cWcYL/7k0se0z3eljMn9Epn6NZFsXleuKQURJ+wbrzeMkvxUM0wHJXAVXMSeDfB
	 ZbrPWawxw6uyyqpYrHMB/13fl0Wcif4QKJ19SDv5GDKjyRLRjO5NrwPIAIt3bpmpXya8c
	 Sp0rWdoEeOUrKFP8Uffx2j+/RFJOSlbwFM7u2nfJTQcDUyNI4E6u1GhFBoeDb1dBGprp/
	 9wkMBu66CS5Ez0AmZ0ECvM/S8Z88Tgua7VTBTLCBlITj1P1Pwa5Y6imFqylV0le5AIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRdeOVWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24EB606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 09:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRdeOVWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CB31F000D9;
	Sat, 19 Dec 2026 09:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797671331;
	bh=6N9F68c/FsZyJOJvJx/gk0kOUaiVmMiiNQtu3ZjQ+j8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRdeOVWSAalsNrmVR/G4OgGNWhBCll8e4GayEa0DkzoozFDDOXxz18IyubTx10jxs
	 5NXR+lsh4YFKqesq1qske2Vcs9S5m3i3kNR0EdK4poOU9nZkB/6QR1GhOaejOiQvSr
	 VMIM/5BOhJqGCwdeyTbWnpdia9IG76DkUAEFkoDXO02h9dS/M0igbBxcMU0YrqvHul
	 OaIAGbQ5GKOgapZpMRXhLWV2l917v+BCqGXP2ZcE5f7yzwa2BEMi08etL8gy+Z7uvZ
	 xbdnhztewi6WXq7XATKJ3xpybHDT2yRoNkY/KtHCTt1J6nV8nVaryunf9gqc/INs9T
	 Sg+ZZICTIAq4w==
Date: Sat, 19 Dec 2026 01:08:48 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ng Tian Xun <luckilystar08@gmail.com>
Cc: linux-perf-users@vger.kernel.org, acme@kernel.org, irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: Re: [PATCH v3] perf stat: Escape cgroup names in JSON output
Message-ID: <ayZJoOBEPuAhcMhN@google.com>
References: <179750500531.93986.1552729946860004907@gmail.com>
 <20261218013445.94382-1-luckilystar08@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218013445.94382-1-luckilystar08@gmail.com>

Hello,

On Fri, Dec 18, 2026 at 09:34:45AM +0800, Ng Tian Xun wrote:
> From: Ng Tian Xun <tianxun.ng@bytedance.com>
> 
> The cgroup field in perf stat JSON output prints the name with %s.
> A systemd-style name with a literal backslash-x escape produces
> invalid JSON. A name with a literal backslash-n is valid JSON but
> decodes to a different name.
> 
> Move the existing JSON string writer out of perf data convert and
> use it for the cgroup field. Treat each byte as unsigned so the
> shared writer escapes control bytes without changing UTF-8. Write
> unescaped runs with fwrite() to avoid issuing one write per byte
> on an unbuffered stream such as stderr.
> 
> Add a perf test that checks cgroup names round trip through JSON
> with counted CPU-clock events. It fails with an invalid escape on
> an unmodified build and passes with the fix. The existing stat
> JSON tests and JSON data converter tests also pass.
> 
> Fixes: df936cadfb58 ("perf stat: Add JSON output option")
> Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
> ---
> Changes in v3:
> - Write unescaped byte runs with fwrite() to avoid one syscall per
>   ordinary byte on unbuffered streams.
> - On x86-64, three perf stat interval rows for a 218-byte escaped
>   cgroup name went from 687 to 42 stderr write/writev calls. The
>   cgroup regression, stat JSON, and data-conversion tests passed
>   on x86-64 cgroup v1 and arm64 cgroup v2.
> 
> Changes in v2:
> - Read /proc/mounts as bytes and decode only the selected mount path.
> - Own and reap the counted workload and perf separately. Capture JSON
>   on stdout and clean up on timeout, SIGINT and SIGTERM.
> 
>  .../tests/shell/stat+json_output_cgroup.sh    | 163 ++++++++++++++++++
>  tools/perf/util/data-convert-json.c           |  43 +----
>  tools/perf/util/stat-display.c                |   3 +-
>  tools/perf/util/string.c                      |  46 +++++
>  tools/perf/util/string2.h                     |   3 +
>  5 files changed, 219 insertions(+), 39 deletions(-)
>  create mode 100755 tools/perf/tests/shell/stat+json_output_cgroup.sh
> 
> diff --git a/tools/perf/tests/shell/stat+json_output_cgroup.sh b/tools/perf/tests/shell/stat+json_output_cgroup.sh
> new file mode 100755
> index 0000000000000000000000000000000000000000..90b96a87d263c23a217f2b39d86d2855d3af1d70
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+json_output_cgroup.sh
> @@ -0,0 +1,163 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
> +# perf stat JSON output preserves cgroup names (no_mlock)
> +
> +set -e
> +
> +shelldir=$(dirname "$0")
> +# shellcheck source=lib/setup_python.sh

I think we can skip this comment now.


> +. "${shelldir}/lib/setup_python.sh"
> +
> +exec "$PYTHON" - <<'PY'
> +import errno
> +import json
> +import os
> +from pathlib import Path
> +import select
> +import signal
> +import subprocess
> +import sys
> +import tempfile
> +import time
> +
> +
> +class Interrupted(Exception):
> +    pass
> +
> +
> +interrupted = 0
> +
> +
> +def interrupt(signum, _frame):
> +    global interrupted
> +    interrupted = signum
> +
> +
> +def check_interrupted():
> +    if interrupted:
> +        raise Interrupted
> +
> +
> +def skip(reason):
> +    print("Skipping: " + reason)
> +    sys.exit(2)
> +
> +
> +def perf_cgroup_mount():
> +    unified = None
> +    with open("/proc/mounts", "rb") as mounts:
> +        for line in mounts:
> +            _, path, fs_type, options, *_ = line.split()
> +            if fs_type == b"cgroup" and b"perf_event" in options.split(b","):
> +                return Path(os.fsdecode(path))
> +            if fs_type == b"cgroup2":
> +                unified = Path(os.fsdecode(path))
> +    return unified
> +
> +
> +workload = """
> +import os, sys, time
> +os.sched_setaffinity(0, {int(sys.argv[1])})
> +with open(sys.argv[2], 'w') as procs:
> +    procs.write(str(os.getpid()))
> +print('ready', flush=True)
> +end = time.monotonic() + 5
> +while time.monotonic() < end:
> +    pass
> +"""
> +
> +
> +def run_stat(cpu, group, node):
> +    args = ["perf", "stat", "-j", "-C", cpu, "-e", "cpu-clock", "-G", group,
> +            "--log-fd", "1", "--timeout", "100"]
> +    # Own the counted process and reap it before removing its cgroup.
> +    with subprocess.Popen(
> +        [sys.executable, "-c", workload, cpu, str(node / "cgroup.procs")],
> +        stdout=subprocess.PIPE, text=True,
> +    ) as worker:
> +        try:
> +            ready, _, _ = select.select([worker.stdout], [], [], 5)
> +            check_interrupted()
> +            if not ready or worker.stdout.readline() != "ready\n":
> +                raise RuntimeError("cgroup workload did not start")
> +
> +            # perf has no workload child. Keep stdout separate from diagnostics.
> +            with subprocess.Popen(
> +                args, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
> +                text=True, env=dict(os.environ, LC_ALL="C"),

Maybe need encodig="utf-8" ?


> +            ) as perf:
> +                try:
> +                    deadline = time.monotonic() + 10
> +                    while True:
> +                        check_interrupted()
> +                        remaining = deadline - time.monotonic()
> +                        if remaining <= 0:
> +                            raise subprocess.TimeoutExpired(args, 10)
> +                        try:
> +                            stdout, stderr = perf.communicate(timeout=min(0.2, remaining))
> +                            check_interrupted()
> +                            return subprocess.CompletedProcess(args, perf.returncode,
> +                                                               stdout, stderr)
> +                        except subprocess.TimeoutExpired:
> +                            continue
> +                finally:
> +                    if perf.poll() is None:
> +                        perf.kill()
> +        finally:
> +            if worker.poll() is None:
> +                worker.kill()
> +
> +
> +def main():
> +    mount = perf_cgroup_mount()
> +    if mount is None:
> +        skip("no perf_event cgroup mount")
> +    cpu = str(min(os.sched_getaffinity(0)))
> +    try:
> +        root = Path(tempfile.mkdtemp(prefix="perf-stat-json-", dir=mount))
> +    except OSError as err:
> +        if err.errno not in (errno.EACCES, errno.EPERM, errno.EROFS):
> +            raise
> +        skip("cannot create a test cgroup: " + str(err))
> +
> +    try:
> +        for name in ("plain", r"test\x2ddata", r"literal\n", 'quote"tab\t', "café"):
> +            check_interrupted()
> +            node = root / name
> +            node.mkdir()
> +            group = str(node.relative_to(mount))
> +            try:
> +                run = run_stat(cpu, group, node)
> +                if name == "plain" and run.returncode and any(error in run.stderr for error in (
> +                    "No permission to enable", "Permission denied",
> +                    "Operation not permitted", "No supported events found",
> +                )):
> +                    skip("cgroup software events are unavailable")
> +                if run.returncode:
> +                    sys.stderr.write(run.stderr)
> +                    run.check_returncode()
> +                rows = [json.loads(line) for line in run.stdout.split("\n") if line.strip()]
> +                if name == "plain" and rows and all(
> +                    row["counter-value"] in ("<not counted>", "<not supported>") for row in rows
> +                ):
> +                    skip("cgroup software events could not be counted")
> +                assert rows, "no JSON rows"
> +                for row in rows:
> +                    assert row["event"] == "cpu-clock", row
> +                    assert float(row["counter-value"]) > 0, row
> +                    assert row["cgroup"] == group, (row["cgroup"], group)

I saw this test fails but it's hard to reproduce.  Can we make it less
flaky?  Probably we can just have a unittest to check JSON output
function directly.

Thanks,
Namhyung


> +            finally:
> +                node.rmdir()
> +            print("Cgroup name round trip: " + repr(name))
> +    finally:
> +        root.rmdir()
> +
> +
> +signal.signal(signal.SIGINT, interrupt)
> +signal.signal(signal.SIGTERM, interrupt)
> +try:
> +    main()
> +    check_interrupted()
> +except Interrupted:
> +    sys.exit(128 + interrupted)
> +PY
> diff --git a/tools/perf/util/data-convert-json.c b/tools/perf/util/data-convert-json.c
> index 40888b7c446710698d1479021e14daca2dcae54b..d7a2640268dd1436862267df44ea19a97c892e68 100644
> --- a/tools/perf/util/data-convert-json.c
> +++ b/tools/perf/util/data-convert-json.c
> @@ -24,6 +24,7 @@
>  #include "util/header.h"
>  #include "util/map.h"
>  #include "util/session.h"
> +#include "util/string2.h"
>  #include "util/symbol.h"
>  #include "util/thread.h"
>  #include "util/time-utils.h"
> @@ -45,40 +46,6 @@ struct convert_json {
>  	u64 skipped;
>  };
>  
> -// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
> -static void output_json_string(FILE *out, const char *s)
> -{
> -	fputc('"', out);
> -	if (!s)
> -		goto out;
> -
> -	while (*s) {
> -		switch (*s) {
> -
> -		// required escapes with special forms as per RFC 8259
> -		case '"':  fputs("\\\"", out); break;
> -		case '\\': fputs("\\\\", out); break;
> -		case '\b': fputs("\\b", out);  break;
> -		case '\f': fputs("\\f", out);  break;
> -		case '\n': fputs("\\n", out);  break;
> -		case '\r': fputs("\\r", out);  break;
> -		case '\t': fputs("\\t", out);  break;
> -
> -		default:
> -			// all other control characters must be escaped by hex code
> -			if (*s <= 0x1f)
> -				fprintf(out, "\\u%04x", *s);
> -			else
> -				fputc(*s, out);
> -			break;
> -		}
> -
> -		++s;
> -	}
> -out:
> -	fputc('"', out);
> -}
> -
>  // Outputs an optional comma, newline and indentation to delimit a new value
>  // from the previous one in a JSON object or array.
>  static void output_json_delimiters(FILE *out, bool comma, int depth)
> @@ -109,9 +76,9 @@ static void output_json_key_string(FILE *out, bool comma, int depth,
>  		const char *key, const char *value)
>  {
>  	output_json_delimiters(out, comma, depth);
> -	output_json_string(out, key);
> +	fprint_json_string(out, key);
>  	fputs(": ", out);
> -	output_json_string(out, value);
> +	fprint_json_string(out, value);
>  }
>  
>  // Outputs a JSON key-value pair where the value is a printf format string.
> @@ -122,7 +89,7 @@ static void output_json_key_format(FILE *out, bool comma, int depth,
>  	va_list args;
>  
>  	output_json_delimiters(out, comma, depth);
> -	output_json_string(out, key);
> +	fprint_json_string(out, key);
>  	fputs(": ", out);
>  	va_start(args, format);
>  	vfprintf(out,  format, args);
> @@ -324,7 +291,7 @@ static void output_headers(struct perf_session *session, struct convert_json *c)
>  	output_json_key_format(out, true, 2, "cmdline", "[");
>  	for (i = 0; i < env->nr_cmdline; i++) {
>  		output_json_delimiters(out, i != 0, 3);
> -		output_json_string(c->out, env->cmdline_argv[i]);
> +		fprint_json_string(c->out, env->cmdline_argv[i]);
>  	}
>  	output_json_format(out, false, 2, "]");
>  }
> diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
> index b337cc23f413185147a3ca62a1027e5fd523c254..e12fe0fce6237625f12dbbf599ce77287a70c3c2 100644
> --- a/tools/perf/util/stat-display.c
> +++ b/tools/perf/util/stat-display.c
> @@ -236,7 +236,8 @@ static void print_cgroup_csv(struct perf_stat_config *config, const char *cgrp_n
>  
>  static void print_cgroup_json(struct outstate *os, const char *cgrp_name)
>  {
> -	json_out(os, "\"cgroup\" : \"%s\"", cgrp_name);
> +	json_out(os, "\"cgroup\" : ");
> +	fprint_json_string(os->fh, cgrp_name);
>  }
>  
>  static void print_cgroup(struct perf_stat_config *config, struct outstate *os,
> diff --git a/tools/perf/util/string.c b/tools/perf/util/string.c
> index c0e927bbadf6ff8e3a75757b375afd089a87da43..9eeee43c200f5d89bbea54eae3e2a1dab2a3257d 100644
> --- a/tools/perf/util/string.c
> +++ b/tools/perf/util/string.c
> @@ -458,3 +458,49 @@ char *strreplace_chars(char needle, const char *haystack, const char *replace)
>  
>  	return new_s;
>  }
> +
> +// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
> +void fprint_json_string(FILE *out, const char *str)
> +{
> +	const unsigned char *s = (const unsigned char *)(str ?: "");
> +	const unsigned char *start = s;
> +
> +	fputc('"', out);
> +	for (; *s; s++) {
> +		if (*s >= 0x20 && *s != '"' && *s != '\\')
> +			continue;
> +		if (s != start)
> +			fwrite(start, 1, s - start, out);
> +
> +		switch (*s) {
> +		case '"':
> +			fputs("\\\"", out);
> +			break;
> +		case '\\':
> +			fputs("\\\\", out);
> +			break;
> +		case '\b':
> +			fputs("\\b", out);
> +			break;
> +		case '\f':
> +			fputs("\\f", out);
> +			break;
> +		case '\n':
> +			fputs("\\n", out);
> +			break;
> +		case '\r':
> +			fputs("\\r", out);
> +			break;
> +		case '\t':
> +			fputs("\\t", out);
> +			break;
> +		default:
> +			fprintf(out, "\\u%04x", (unsigned int)*s);
> +			break;
> +		}
> +		start = s + 1;
> +	}
> +	if (s != start)
> +		fwrite(start, 1, s - start, out);
> +	fputc('"', out);
> +}
> diff --git a/tools/perf/util/string2.h b/tools/perf/util/string2.h
> index 4c8bff47cfd3014d92d3082f642fbf1c14b2ec3d..f04d3e59320ea47dabf1c8ba4bb9030018499a24 100644
> --- a/tools/perf/util/string2.h
> +++ b/tools/perf/util/string2.h
> @@ -6,6 +6,7 @@
>  #include <linux/types.h>
>  #include <sys/types.h> // pid_t
>  #include <stddef.h>
> +#include <stdio.h>
>  #include <string.h>
>  
>  extern const char *graph_dotted_line;
> @@ -43,4 +44,6 @@ char *strdup_esq(const char *str);
>  unsigned int hex(char c);
>  char *strreplace_chars(char needle, const char *haystack, const char *replace);
>  
> +void fprint_json_string(FILE *out, const char *s);
> +
>  #endif /* PERF_STRING_H */

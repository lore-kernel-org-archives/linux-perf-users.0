Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213763;
	b=mpvnaK7UuagvI4PSooMdFFkFZjXA2IdUy4H1uUAkkbSFsv1JDiuYFgqx/SiJ+YDWtlsV
	 qrlldDK2AVdi8OjGmoA5OIhoAEAorMWVgDtWGsmadCIw1xUjxpVdypam5xr+4yXYgJx38
	 hMNqZKwQR2Lu5GMJD3B2lNvl/1Zyvy4yFfoVbP/9LNxzJavn+J0E4GWun12TlQTMYoO+N
	 vWeX4a+L4nJDU3JdSZXlILIAT14MIrvnvsnyoeiD8eks5pZv1NtfQbslnCI0BRO7MSn2t
	 EUfP/8xlqmX8hbdylSsbU4Oq41f1fOlnbyKEfhY+CyoGIc3PTtPuTtwNdnLnmK69Bpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FkwxnI8ZMXsAHvxi4qKCC0h9V9vm/fPc0g6LLMFF7xI=;
	b=3VTgMblg2AdRbrzw4POW0EoD3eUHQyzcP5YSx07H9MQ29rCbjL3vg/nBOsJduqPH5xsl
	 rqY5z04QoNN1AejHWeq/1vhomO4gFRKqBAHr8kIUpBc78soq1Cbzngc/s/t4wsmxV7GZu
	 f+f7oqU+c2gDvV/NslMbwrAyEeuejNvhxcgcCsISz+pORwfWsChKcMSY0yaZOsK+sV8W8
	 frPQvC6kA+j+vxPKwp+6OEcRZ7MOOj3oB4XKZHwKQyQBrbRxq3jO2Tps9rHCP6tlDzRp1
	 sicp2LrUcFnnJa2QoCmEm2pUkCapRqQ8GAJvLoHmySmaZQllI8pwUsNsonEw0EK1sqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv7p3RcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A11606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv7p3RcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1760D1F0089C;
	Wed,  2 Dec 2026 12:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213762;
	bh=FkwxnI8ZMXsAHvxi4qKCC0h9V9vm/fPc0g6LLMFF7xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nv7p3RcUaCWjH5ayEEZ6vFn/nDWILOfFMd7TbJWJNiXUf0vdB7z4ITCJZBTT8jXiR
	 JGphZ6GQ/LWgNfiCLxA/1lqxQwXsueUvXD+vCJjdq1MDho0eToyv2ZTNUpYjJ02YRZ
	 ZTkMVm0fyEcUZy8DA0UfXmYWOiH2SjY71Lex5R7zpiDyfSaKJFS/TcgnN4beR2Hx2s
	 jXcgvqxReI+nx4+Dz9VooTWI2I1QyleAOLDjhM7ynAMUIr5TVnNfItZofk7JMbH/e6
	 jMVD9ogwF6Xuod89oSDe4fWi5cG9v1FtFkCKzkRzxQHzMOnlZVxEYeM7vUoPKl//y2
	 045+D+wLq7uug==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v3 18/18] perf tests report: Exercise the TUI browsers
Date: Wed,  2 Dec 2026 09:14:34 -0300
Message-ID: <20261202121434.2224-19-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202121434.2224-1-acme@kernel.org>
References: <20261202121434.2224-1-acme@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Run report and annotate on a pty and press the help, zoom and source
keys, then check that the screens were drawn.  Needs python and
libslang.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/report_tui.sh | 120 +++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)
 create mode 100755 tools/perf/tests/shell/report_tui.sh

diff --git a/tools/perf/tests/shell/report_tui.sh b/tools/perf/tests/shell/report_tui.sh
new file mode 100755
index 0000000000000000..bc96e1452ee93b97
--- /dev/null
+++ b/tools/perf/tests/shell/report_tui.sh
@@ -0,0 +1,120 @@
+#!/bin/bash
+# perf report and annotate TUI tests
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+
+# shellcheck source=lib/setup_python.sh
+. "$(dirname "$0")/lib/setup_python.sh"
+
+if ! perf check feature -q libslang; then
+	echo "[Skip] No libslang support"
+	exit 2
+fi
+
+err=0
+tmpdir=$(mktemp -d /tmp/__perf_test_tui.XXXXXX)
+perfdata="${tmpdir}/perf.data"
+tui_keys="${tmpdir}/tui_keys.py"
+
+cleanup() {
+	rm -rf "${tmpdir}"
+
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	echo "Unexpected signal in ${FUNCNAME[1]}"
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+# The TUI needs a terminal, so run it on a pty and feed it the keys a
+# user would press.
+cat > "${tui_keys}" <<'PY'
+import fcntl, os, pty, select, struct, sys, termios, time
+
+outfile = sys.argv[1]
+keys = sys.argv[2].encode()
+cmd = sys.argv[3:]
+
+pid, fd = pty.fork()
+if pid == 0:
+	os.environ["TERM"] = "xterm"
+	os.execvp(cmd[0], cmd)
+
+fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 40, 120, 0, 0))
+
+start = time.time()
+next_key = start + 1.5
+deadline = start + 20
+with open(outfile, "wb") as out:
+	while True:
+		now = time.time()
+		if now > deadline:
+			os.kill(pid, 9)
+			sys.exit(2)
+		if keys and now >= next_key:
+			# The browser may exit before all keys are consumed,
+			# which closes the pty and makes os.write() raise EIO.
+			try:
+				os.write(fd, keys[:1])
+			except OSError:
+				break
+			keys = keys[1:]
+			next_key = now + 0.7
+		r, _, _ = select.select([fd], [], [], 0.1)
+		if r:
+			try:
+				chunk = os.read(fd, 65536)
+			except OSError:
+				break
+			if not chunk:
+				break
+			out.write(chunk)
+			out.flush()
+
+_, status = os.waitpid(pid, 0)
+sys.exit(os.waitstatus_to_exitcode(status))
+PY
+
+run_tui() {
+	local desc="$1" keys="$2" expect="$3"
+
+	shift 3
+	echo "TUI ${desc}"
+	if ! "${PYTHON}" "${tui_keys}" "${tmpdir}/${desc}.out" "${keys}" "$@"; then
+		echo "TUI ${desc} [Failed: TUI exited with an error]"
+		err=1
+		return
+	fi
+	if ! grep -qa "${expect}" "${tmpdir}/${desc}.out"; then
+		echo "TUI ${desc} [Failed: missing '${expect}']"
+		err=1
+		return
+	fi
+	echo "TUI ${desc} [Success]"
+}
+
+echo "TUI record"
+# One user-space event keeps perf.data from opening the multi-event
+# selection menu on hybrid systems; -q on report suppresses startup
+# dialogs such as the kptr_restrict warning that would eat a key.
+if ! perf record -q -e cpu-clock:u -o "${perfdata}" -- perf test -w noploop 1; then
+	echo "TUI record [Failed: perf record failed]"
+	cleanup
+	exit 1
+fi
+
+run_tui "report" "q" "Overhead" perf report -q --tui -i "${perfdata}"
+run_tui "report help" "?qq" "Help" perf report -q --tui -i "${perfdata}"
+run_tui "report dso zoom" "dq" "Overhead" perf report -q --tui -i "${perfdata}"
+run_tui "report thread zoom" "tq" "Overhead" perf report -q --tui -i "${perfdata}"
+run_tui "annotate" "q" "Percent" perf annotate --tui -i "${perfdata}"
+# noploop is built without debug info, so 's' opens the "no source code"
+# warning and the first 'q' only dismisses it; the second one quits.
+run_tui "annotate source" "sqq" "Percent" perf annotate --tui -i "${perfdata}"
+
+cleanup
+exit $err
-- 
2.56.0


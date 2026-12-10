Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924440;
	b=ppn4XlcXtMcAX31lUKUqoifzT+Q3ru3liTmVaLKQweYS3s8lDEH8RNAzdEtPnHfC+Vgc
	 CqOrzLg6DPBECfoYmMpQrGNIt34twsHrYhdCRUZEURQqzq0koXWzMnZjSxx1UtjWIbh5D
	 mh9NdO4TtXTXpYvXfQc2jJfuxJkamSQGeNxo3vMrnPVFDcUvVyd/NEHPHBUEQZvfyuLgO
	 1+TVwPNMwQrb6RflVJH369fuAwWrJt9pV07OJPOlGQU4WDODsnKHosO+rs3A7LvUfqt3t
	 NTABIr9osVmMbFYOgX1w1ZJAEh/t//PdSm82sAOq0u00xbh9Owm+vlf/QRDEie1kLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9VDW5cirQqhDFKS7tiY5UnVA3U2WP7Qg/buigfczWE=;
	b=Pa9MPB1ytptXrvXwih/CdvJ/RJ2Pxk4X3EomrYwnasCyLAtMWHjnw0NR3JfrVjofngNH
	 0vKHu6snj5U3fUynbNfhMHcUGWKKQvZUdNQuIobYGaXBQqjr36OorSEi6m5tuG7aqa7Cp
	 1fX2kiKZH4uwnXdPTq+SCUGmXvlZQr4899K6vfDszbnXKcDVmLtRQSmgUuTpb7dqMF1dU
	 iVVPDmSK27KDOoOx4OyASkCtyLoS+dz6o/DzfYEYcStFNiSHORBa0A6PfL9v99JNAR0gp
	 o6jChpDjhti9/96T0CzhkELKutGqO9XLvYlR0ZLJWIjjXO1DMhI5/SZwlC7XLd7sdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMattGSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D4606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMattGSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4850E1F0092B;
	Thu, 10 Dec 2026 17:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924439;
	bh=c9VDW5cirQqhDFKS7tiY5UnVA3U2WP7Qg/buigfczWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fMattGSUyHo5so4pSus97xx5as6zl8vXsI4BE3kaqxeTfq9swSAkWUCLA7IFHorNZ
	 LVtqv+nE8l8OkHgeHjtPF0VduqG9q9XaqFCFIUluEDLC/JrfwuT8EXEQAvFCJOmRrQ
	 SgI6FlU9OuQhtxY9rW1hbxVMv2nu5ORCjzhKkR1v4BRyoNAcRTXEU2fl0yAd4xtkll
	 KZWHJE8brlXEXS9PUsGUzhLAu/ZiC+dcSHUypV6ag5bsOGsfOEii7mZD1ilQNFZU7V
	 n7ET7SMdlrcN6R9M8pf9ap5CVeXSrpvesXBwpf2P50buIaGVmH7+IT/ECQ6dZYf4fa
	 30gwWfYKM7Lfg==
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
Subject: [PATCH v4 9/9] perf tests: Check perf list options
Date: Thu, 10 Dec 2026 14:39:49 -0300
Message-ID: <20261210173949.23322-10-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210173949.23322-1-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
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

Verify that --unit restricts the listing to the events of one PMU, that
--details prints event encodings the default listing omits, and that
--deprecated is a superset of the default listing.

Capture the plain listing, the deprecated listing and the plain
listing again back to back, and require only the lines present in
both plain captures to appear in the deprecated listing, so a
tracepoint or DRM client that appears or disappears between the
captures is not reported as lost by --deprecated.  The python setup
for the JSON subtest now runs in a subshell, so only that subtest is
skipped when python is missing.  A failed capture fails the options
subtest instead of skipping it, and the script exits 2 when every
subtest skips, so the harness reports TEST_SKIP rather than a pass.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/list.sh | 120 ++++++++++++++++++++++++++++++++-
 1 file changed, 117 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/list.sh b/tools/perf/tests/shell/list.sh
index d4a0b04154d636f0..04952a6dbb43592e 100755
--- a/tools/perf/tests/shell/list.sh
+++ b/tools/perf/tests/shell/list.sh
@@ -5,12 +5,17 @@
 set -e
 
 shelldir=$(dirname "$0")
-. "${shelldir}"/lib/setup_python.sh
 
 list_output=$(mktemp /tmp/__perf_test.list_output.json.XXXXX)
+list_options_dir=""
+nr_passed=0
+nr_skipped=0
 
 cleanup() {
   rm -f "${list_output}"
+  if [ -n "${list_options_dir}" ]; then
+    rm -rf "${list_options_dir}"
+  fi
 
   trap - EXIT TERM INT
 }
@@ -26,11 +31,120 @@ test_list_json() {
   # Generate perf list json output into list_output file.
   perf list -j -o "${list_output}"
   # Validate the json using python, redirect the json copy to /dev/null as
-  # otherwise the test may block writing to stdout.
-  $PYTHON -m json.tool "${list_output}" /dev/null
+  # otherwise the test may block writing to stdout.  The python setup
+  # exits with 2 when python is missing, so run it in a subshell: only
+  # this subtest needs python.
+  local rc=0
+  ( . "${shelldir}"/lib/setup_python.sh; $PYTHON -m json.tool "${list_output}" /dev/null ) || rc=$?
+  if [ "${rc}" -eq 2 ]; then
+    echo "[Skip] json: python not available"
+    nr_skipped=$((nr_skipped + 1))
+    return 0
+  fi
+  if [ "${rc}" -ne 0 ]; then
+    return "${rc}"
+  fi
+  nr_passed=$((nr_passed + 1))
   echo "Json output test [Success]"
 }
 
+test_list_options() {
+  echo "Check perf list options"
+  local dir="${list_options_dir}"
+  local plain unit details deprecated
+
+  if [ -z "${dir}" ]; then
+    dir=$(mktemp -d /tmp/__perf_test.list_options.XXXXXX)
+    list_options_dir="${dir}"
+  fi
+  plain="${dir}/plain.txt"
+  unit="${dir}/unit.txt"
+  details="${dir}/details.txt"
+  deprecated="${dir}/deprecated.txt"
+
+  # Capture the plain listing, the deprecated listing and the plain
+  # listing again, back to back and before the other checks: dynamic
+  # events (probe tracepoints, DRM clients) can appear or disappear
+  # while other tests run in parallel, and a plain-only line would
+  # then look like --deprecated lost events.  Only lines present in
+  # both plain captures are required in the deprecated listing, so
+  # an event that appears or disappears between the captures is not
+  # reported as lost by --deprecated.
+  if ! perf list --no-desc > "${plain}" 2>/dev/null; then
+    echo "[Fail] list: perf list failed"
+    return 1
+  fi
+  if [ ! -s "${plain}" ]; then
+    echo "[Skip] list: perf list produced no events"
+    nr_skipped=$((nr_skipped + 1))
+    return 0
+  fi
+  perf list --no-desc --deprecated > "${deprecated}" 2>/dev/null ||
+    { echo "[Fail] list: perf list --deprecated failed"; return 1; }
+  if ! perf list --no-desc > "${dir}/plain2.txt" 2>/dev/null ||
+     [ ! -s "${dir}/plain2.txt" ]; then
+    echo "[Fail] list: perf list failed"
+    return 1
+  fi
+
+  sed '/^$/d' "${plain}" | sort > "${dir}/plain.sorted"
+  sed '/^$/d' "${dir}/plain2.txt" | sort > "${dir}/plain2.sorted"
+  sed '/^$/d' "${deprecated}" | sort > "${dir}/deprecated.sorted"
+
+  comm -12 "${dir}/plain.sorted" "${dir}/plain2.sorted" > "${dir}/plain_both.sorted"
+
+  if comm -23 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+    echo "[Fail] list: --deprecated lost events from the default listing"
+    comm -23 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | head -5
+    return 1
+  fi
+
+  # --unit lists a single PMU.  The software PMU is part of perf, so
+  # it is available on every architecture.
+  if ! perf list --unit software > "${unit}" 2>/dev/null; then
+    echo "[Fail] list: perf list --unit software failed"
+    return 1
+  fi
+  if ! grep -qx '  task-clock' "${unit}"; then
+    echo "[Fail] list: task-clock is not listed for the software PMU"
+    return 1
+  fi
+  if grep 'Unit: ' "${unit}" | grep -qv 'Unit: software'; then
+    echo "[Fail] list: --unit software printed an event from another unit"
+    return 1
+  fi
+
+  # --details prints the encoding used internally by each event, which
+  # the default listing does not show.  task-clock is a software event
+  # built into perf, so its encoding is seen on every architecture.
+  perf list --details > "${details}" 2>/dev/null ||
+    { echo "[Fail] list: perf list --details failed"; return 1; }
+
+  if ! grep -qx '        software/config=1/' "${details}"; then
+    echo "[Fail] list: --details did not print the task-clock encoding"
+    return 1
+  fi
+  if grep -qF '        software/config=1/' "${plain}"; then
+    echo "[Fail] list: the default listing printed event details"
+    return 1
+  fi
+  if ! grep -qx '  task-clock' "${plain}"; then
+    echo "[Fail] list: task-clock is missing from the default listing"
+    return 1
+  fi
+
+  if ! comm -13 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+    echo "list: note: no deprecated events on this system"
+  fi
+
+  nr_passed=$((nr_passed + 1))
+  echo "Check perf list options [Success]"
+}
+
+test_list_options
 test_list_json
 cleanup
+if [ "${nr_passed}" -eq 0 ] && [ "${nr_skipped}" -gt 0 ]; then
+  exit 2
+fi
 exit 0
-- 
2.56.0


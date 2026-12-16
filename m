Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379864;
	b=32po6VKr3eXpz0DutBX/JqUKFKhPb54PYnHf6UfIgZ5agffrsrglzTTGfOT74BU7T4PE
	 3SJa4oc0lwx/EtOu6lPMh7cBtgS8Li9Am30kueDvPH4bb4JT7QmE2LkG7F+xFTXx1iW4Y
	 koY7pXDeMHk+WizFg6moAwni9lWQwUApskBiZCpW5T8AGHeD6dyoKezM/z95LCZBkQIfB
	 8DxHDwBl3wm8Y+sjnJCroaI9N4jVFBX/Y7d68trftWEMyABDZK2fA6hCh691fN7iy/ous
	 7LDe6zvJ+VORCx+ha+A+qErTnNM5Mq0Qv05mSeWzt1h9hdZ4qekNEH2ux35MFMN8XqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IizdvOuZZMIHelv7G2s0LnFu1HJ2ip3Gd9w5wQygWiQ=;
	b=uRXCAx/7iPgqrG9hYD6bo1blrPSYWw11Qn4YcGpMoPIVbfw/P8eSmAAkpw9fndCdcAW0
	 dBzMLgDZtnG3TUsM8a42BvKfzU7sYJ2o+uDD2f+X1zpoQW7/J9r5xbqh5gaotjkikm6eo
	 A3T3teMIyxmupL7dV2j1vLHW2T1syYa37OXoFKM8XwuJ6D6gOr9MmJnQZ7+QIn24jPWUL
	 vP8mUcA0u12+hKFi2/BwsAnB2uoWHzLL3jVccQnkUZfqC7kncvhjJ4xhqKBmmrTG2Uq54
	 retO4O7Rw3sj0eukwYy7mYaorbJb01KexOfBiWLYfUsux7mcnnngewtiAVyKN3JaEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzQaMvi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660D8606A326;
	Wed, 16 Dec 2026 00:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzQaMvi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F381F01566;
	Wed, 16 Dec 2026 00:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379864;
	bh=IizdvOuZZMIHelv7G2s0LnFu1HJ2ip3Gd9w5wQygWiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzQaMvi7ZLuT3mqxkqqB0OYaaIlLx6TXt1g2q2J8q26DB1NivVpjcHDh4q0EUARLX
	 jtT7MP7T68fPBOqJtSl/SdL7iUxGlbwy7SjB1MQ9w+XaD4jwRFHSFkka+WSJn3O8UD
	 3CM2z4rqeM9pGYEvzoG1+Lzn6Emn+0fXr9He01s3hvpxd7XBq78JjAkoemMZKC4SIu
	 7PbzqeoeZeD+qW2xRceh9HJA6zBmaB7xjuuw5v+TOTxwJFXfYo9gDlSO8UgLKFI9y1
	 ViRs91jwO6dUM2L3H5et/ZDiMglTcUHhPKrB4KDEu7BuoOp6c6zAKIS/tlSxj4AcMz
	 8ruIgQPZF6C+w==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 6/6] perf test: Skip the data symbol test when recording is not permitted
Date: Tue, 15 Dec 2026 21:10:35 -0300
Message-ID: <20261216001035.571700-7-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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

The AMD branch records with '-C 0', which needs CPU event access denied
to unprivileged users with kernel.perf_event_paranoid >= 1, and neither
branch checked the record's exit status: check_result() then ran 'perf
mem report' on an empty file and the test reported FAILED for an
environment that simply cannot record.

Probe with a trivial record using the same flags first, and exit 2
(skip) only if it fails with a permission refusal (perf_event_paranoid,
matched under LC_ALL=C so a localized strerror cannot hide it); other
probe failures fall through so the real record below reports them.

Fixes: 60abedb8aa902b06 ("perf test: Introduce script for data symbol testing")
Cc: Leo Yan <leo.yan@linux.dev>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/test_data_symbol.sh | 34 ++++++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/tests/shell/test_data_symbol.sh
index 8d47f14a8802728f..22fe8f438f41f5cd 100755
--- a/tools/perf/tests/shell/test_data_symbol.sh
+++ b/tools/perf/tests/shell/test_data_symbol.sh
@@ -46,7 +46,7 @@ check_result() {
 cleanup_files()
 {
 	echo "Cleaning up files..."
-	rm -f ${PERF_DATA}
+	rm -f ${PERF_DATA} ${ERR_FILE}
 }
 
 trap cleanup_files exit term int
@@ -80,12 +80,40 @@ if (($is_amd >= 1)); then
 		fi
 	fi
 
+	# Probe with a trivial workload, with the same flags as the real
+	# record below: '-C 0' needs CPU event access, denied to
+	# unprivileged users with kernel.perf_event_paranoid >= 1. Only a
+	# permission refusal is a skip, not a failure of the symbol
+	# resolution; other probe failures fall through so the real
+	# record below reports them (a broken record must not skip).
+	# LC_ALL=C keeps the text match locale-independent.
+	if ! probe_out=$(LC_ALL=C perf mem record -o /dev/null -C 0 -- true 2>&1 >/dev/null); then
+		case "$probe_out" in
+		*ermission*|*perf_event_paranoid*|*"Access to performance monitoring"*)
+			echo "Skip: cannot record memory events on this system"
+			exit 2
+			;;
+		esac
+	fi
+
 	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
 	# support user/kernel filtering and per-process monitoring on older
 	# kernels, spin program on specific CPU and test in per-CPU mode.
-	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM 2>"${ERR_FILE}"
+	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 else
-	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${ERR_FILE}"
+	if ! probe_out=$(LC_ALL=C perf mem record --all-user -o /dev/null -- true \
+		2>&1 >/dev/null); then
+		case "$probe_out" in
+		*ermission*|*perf_event_paranoid*|*"Access to performance monitoring"*)
+			echo "Skip: cannot record memory events on this system"
+			exit 2
+			;;
+		esac
+	fi
+
+	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 fi
 
 check_result
-- 
2.56.1



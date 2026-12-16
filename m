Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385651;
	b=guYUvl2sLEQDTUKCNC/aFsC3KuUgwmQlrCWDeWU6UOIJ26rhma7By1yH+ZJQAkZd79ji
	 dNLYDdnaWRO7x0eFGiExkxjUkLg1uR/koeOyZ5MpU0X0vj7AKGQk9kzwu2DaIMT6Tg/gK
	 J20yYo/VAI1/dOY1uHPJfp/Ou/aoBV+6sLKxYtNsyMq8ujRifT+KEF2/XZjbWYAQ6REZ5
	 6wDn8Tv7iFvpUCSXjm7vrei3tBj2OkjUx7Sn1rhsCraY3bNlymB+cTGvNH41itwYMqiAg
	 0BsQkUWCH3Y16oppHWWbRVcrSPF0Fgk2YKYw//cYMkvJUyq7/uUOK+Nf3OSVUurHAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MPO1Oop+fvQ77MqwYN7q0h4jwrY6zoC8iwuk8mpNDfE=;
	b=zIVmEW5392ZAq/NuhZ44np8lp55mesOo94eC4zPK6s2MKtFOOnyyTqaQEHTEFMFzIKOi
	 eyheC+LXDhEP9lShRVArcKPL/G4k639Abq8jRRuTg4WlA/zmbNtUbXeWsQugfAY9KEAV6
	 eACpSVUIZ32Jb44t9/PhLybarzO0Jdu9jyfJzn3Cwoz/c+IkHjQS6/ejnvD3mYGIGEHEM
	 S6nxYkhGaA33tqBGVZMA768SQi35FG26gGjNBTCtXWkPYVuWQxnpGQeZltabXzectaZFd
	 J/TjD75TGB94iaT9yd4mCu7CYvG1Bkczf43c2iW8TzpMKfX6/3irgkCNdiN5Ksumabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqoLQHrX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9065606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqoLQHrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8605F1F00936;
	Wed, 16 Dec 2026 01:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385651;
	bh=MPO1Oop+fvQ77MqwYN7q0h4jwrY6zoC8iwuk8mpNDfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hqoLQHrXjZyGJwwkjHlELIxhqR0sgwkzCqtY2rvsak5+/ETRSxnDKIJey+09qa+TG
	 1C2KXllaEBR82gMCNk8BjN9MJ5SdLUzxd/EiTmbI/ngJShVaopmfCpKNL30wiNOuiw
	 S3+CchaKVYcs3A/78OTzl/QRUgMggaGbEiTqgDzXvA85JcHOR5o3/63qhGydCC33mR
	 gM4txb1jqNm1kw9v1crPeqWgGdhNphvDUrx3lTbywcIKwXfRl/m6w18162Gk7NJynp
	 NTu6cK7SC8vjZMBP2ZDE7CLWGggmlUVfToeXAc1U55xCeV4tvpvNwWfWsz9VC7hZQW
	 b4Vq743beXCUA==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 5/6] perf tests: Clean up the data type profiling files on the early skips
Date: Tue, 15 Dec 2026 22:46:54 -0300
Message-ID: <20261216014655.26066-6-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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

data_type_profiling.sh created perfdata/perfout with mktemp before the
two 'exit 2' skip guards, so every skip on a PMU that can't record
memory events leaked both files in /tmp.

Move the mktemps below the guards: skips happen before any file exists,
and the existing EXIT trap still reports unexpected exits the way it
always did.

Fixes: eb27e1c885ea75c1 ("perf test: Skip perf data type profiling tests for s390")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Thomas Richter <tmricht@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_type_profiling.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/data_type_profiling.sh b/tools/perf/tests/shell/data_type_profiling.sh
index 57203e0e5f857540..82ce5bf20cf16451 100755
--- a/tools/perf/tests/shell/data_type_profiling.sh
+++ b/tools/perf/tests/shell/data_type_profiling.sh
@@ -12,8 +12,6 @@ testtypes=("# data-type: struct Buf" "# data-type: struct buf" "# data-type: str
 testprogs=("perf test -w code_with_type" "perf test -w datasym" "perf test -w false_sharing")
 
 err=0
-perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXX)
-perfout=$(mktemp /tmp/__perf_test.perf.out.XXXXX)
 
 # Check for support of perf mem before trap handler
 perf mem record -o /dev/null -- true  2>&1 | \
@@ -28,6 +26,9 @@ then
   exit 2
 fi
 
+perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXX)
+perfout=$(mktemp /tmp/__perf_test.perf.out.XXXXX)
+
 cleanup() {
   rm -rf "${perfdata}" "${perfout}"
   rm -rf "${perfdata}".old
-- 
2.56.1



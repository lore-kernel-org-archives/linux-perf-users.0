Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052659;
	b=cLERSdSI5zqmvVAa/jRj7Ylkiqo6Wa+TLSXIrMO5j5krPin2eSDUlZuRSzvMGWORgprg
	 ySwmpQ0n2WWE+p9lXJoMH95/aN/7BKfGPSYezV3cxl+LkZQD1bB3YH5Zl/T2hn8CbaW8A
	 a1uyR+qZ9GQUPAv6SzjEZpR2sZfuq1SIwhc3YSroXZvGEb9cN9zT4LY56ovqvnmClFWvv
	 SHlFLxks0nspyjAfSavltgUumpWfb9NzMlNo+oSTmqPdVi27k+kmNxdLNb6fQz+SDnrj/
	 5T/pPKZMBbSLaXA1yCZQ+bOkPwoAv4luM7rYzuWxOE1dWIUAR6u8rymtB5Zgv+87OMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=162Stc/T/khupMnIU8DVz/98fdaF+lG8AcRiq+iT24E=;
	b=0RmSQhT+K3UQVR4Zz5w6ez0Hxq66uuGyeVxUZ/vD3OFaQa+1xz6qdgDa6FbOBDVIhs1A
	 RXx6FRtPm67+msqx+q5h4wU1/Syd6OnQiP+i1w/JwuMeHUz6y4r0N9Qn7C9s/Jij2HR0g
	 dgBAxzZH/7fY26wJvvazXlCSD2ut95j9HCWv19T1I4rrXAUPB66zQnR9dkaemFrFUa4xr
	 w+x4EfiRiO8CINVpkU6dgZaVj71UsnKD0CE4WlG89K/49AfaKKPiCOM9Vbi8a4eawZGSv
	 7BVW4je/26hJgnN4YwWUoIAzNlEKdZL8NbBViTlw68G4pF/vTCyCG/NG5Y4K3n0FZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izRMEo6e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD02606A687;
	Sat, 12 Dec 2026 05:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izRMEo6e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7414E1F01564;
	Sat, 12 Dec 2026 05:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052658;
	bh=162Stc/T/khupMnIU8DVz/98fdaF+lG8AcRiq+iT24E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izRMEo6eEqMuHIx+JxJRtheFVVyMHB7bmklHHj/v5BWZ5uQctOhCWWJDWSWYrupvK
	 /Fjf33QGv9riXhbyEOHdRkZXM7vP9Z4rt85AItKmdp5wqDVMzsw32e8lwH+riFaibJ
	 cgNoKUPNabfMHEFfkA+901UExJZfDrgpnJEggWXSjTOv5t+s0oG7twU4emHQNPzSRG
	 ZxQp3Z6gsVxC+oltmQKiXIVMZ/h2/YsLLbJk8Fa0K9wWcp+TBRRfngKl1S3xnLfJFa
	 4ooZ0HzrmI6KwezcpG3D90+zmWxXWnh7T1m1Buv5lNhPqHNZg/FQtCkCzH2WK0Anob
	 KCAzz6Skks/+g==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v3 03/26] perf dso: Save errno before pr_debug() in do_open()
Date: Fri, 11 Dec 2026 21:17:12 -0800
Message-ID: <20261212051736.195902-4-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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

In do_open(), pr_debug() can call stdio, time, or UI helpers that modify
errno when verbose logging is active.  Save errno right after open()
fails before calling pr_debug(), so the EMFILE retry check is not
affected by debug logging.

Fixes: a08cae03f430 ("perf tools: Allow to close dso fd in case of open failure")
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index c9e946d0061f8466..1c96aee0dbdf8ea7 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -553,12 +553,14 @@ static int do_open(char *name) __must_hold(&dso__data_open_lock)
 {
 	do {
 		int fd = open(name, O_RDONLY|O_CLOEXEC);
+		int err;
 
 		if (fd >= 0)
 			return fd;
 
+		err = errno;
 		pr_debug("dso open failed: %m\n");
-		if (!dso__data_open_cnt || errno != EMFILE)
+		if (!dso__data_open_cnt || err != EMFILE)
 			break;
 
 		close_first_dso();
-- 
2.56.1.987.g2ec0ab4260-goog


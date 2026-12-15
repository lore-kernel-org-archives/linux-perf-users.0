Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314305;
	b=Ou3muDa/zkZsdmuUvsmPjtLUBKPm2xr7JZ7lr6dJBMJtHvd6zzP6tTGJ1znHcu/V42Zq
	 8uCafeuNM/Bak6aovtI+1sngn8iV4COSURlzclT9vyDjS5mnbtxWkM3BPeMdV0IJvbPHG
	 LUhqr05soXJX650FA15CUGaJ4aB83TywFKSyseC45hPV3YUCwREClOIQ6bWZzW5qHiGd1
	 s+oExNeGqxrhafAlm6sQbmCmTsvwA5erPx3p+2KnCHmEl/X+p+HnGDb0v88PwtjFzj3so
	 vTqbbVU8GS0Hq7jxfyOub4glNM0A7ywyHnNheMl60nNp8+0kNwu6Hs3vMZa7b0g/2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314305;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T4DlPz+VzVpHh4SujeD9CoqcM4nXkhRGSK44CBl1il8=;
	b=38VSduZOCbRm8mFci3Wf35OhvAFiY9GydgkrsqlCWinufEAAwBFx6oHys59m5nF9Vp+B
	 GOeEys6jhq7q2pdb4fk3atXlN1dp92O7aW0Lk5AwnJfXXYgPaOlVllVdnptao6y2rmym1
	 OGDuviviJcOM9Q/wDCmuwH+VkOR183QnGkfSzXEGsGuoD/lID9znhBcRoLa4kbyIxb25a
	 qu8zxfaNblTSXMAZK2iTys9pjpw5jJTLyqeInd0B0N2A6C1OL15ljG4IJ03NzJJi+QSmE
	 QFb8OXV7JDyEiRtTzBzkd1dMrnhxDkpB4aTYlfeyq+OMNa7uyePsaX3VqyKK5M0Cz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Akj5CFwx;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A740606A322;
	Tue, 15 Dec 2026 05:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A740606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Akj5CFwx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797314293; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=T4DlPz+VzVpHh4SujeD9CoqcM4nXkhRGSK44CBl1il8=;
	b=Akj5CFwx9AwSyfSt8THQX6i2nttXL6J4AOxVDpqHQZWk7oZfrtgdWNAksgf+VSZyyG8iVKlwS02oDv5AAFs4kAt+wuG/e9GNfBI65RZDSy7qE08MzXnPoqb/YFedT4ORSq6fQi6y+tp+nlHy6KiuX4aw5uhhKslosPe/LyaTQXs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R521e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHNzI2x_1797314271;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHNzI2x_1797314271 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 13:58:11 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	alexander.deucher@amd.com,
	akpm@linux-foundation.org,
	thomas.falcon@intel.com,
	tmricht@linux.ibm.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf: Retry unsupported implicit guest filtering
Date: Tue, 15 Dec 2026 13:57:49 +0800
Message-ID: <20261215055749.3473615-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214023222.613168-1-jiangtianfeng@linux.alibaba.com>
References: <20261214023222.613168-1-jiangtianfeng@linux.alibaba.com>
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

When a PMU does not support guest exclusion, the PMU feature probe sets
missing_features.exclude_guest and evsel__disable_missing_features()
clears exclude_guest and exclude_host. However,
evsel__detect_missing_features() does not check this flag, so an affected
event can fail with EINVAL without using the existing fallback.

Check the PMU flag in the retry condition and clear only implicit
host/guest exclusions. The cleared attributes bound the fallback to one
retry. Preserve explicit :G/:H/:GH requests even when another missing
feature triggers the retry, so fallback cannot silently change the
requested measurement scope.

Keep exclude_GH tied to explicit event modifiers so implicit GH defaults
combined with other modifiers cannot suppress the fallback. Avoid
re-entering the EOPNOTSUPP fallback after a previous fallback, preventing
an infinite retry loop.

Qoder, an AI coding assistant, identified the missing retry and helped
prepare and validate this fix.

Fixes: 3b193a57baf1 ("perf tools: Detect missing kernel features properly")
Fixes: dcbe6e51a0bb ("perf parse-events: Set default GH modifier properly")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 tools/perf/tests/parse-events.c | 23 +++++++++++++++++------
 tools/perf/util/evsel.c         |  2 +-
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/tools/perf/tests/parse-events.c b/tools/perf/tests/parse-events.c
index 4b1ecbfb8d09..50271db96387 100644
--- a/tools/perf/tests/parse-events.c
+++ b/tools/perf/tests/parse-events.c
@@ -424,13 +424,18 @@ static int test__checkevent_exclude_guest_modifier(struct evlist *evlist)
 
 static int test__implicit_gh(struct evlist *evlist)
 {
-	struct evsel *evsel = evlist__first(evlist);
+	struct evsel *evsel;
 
-	TEST_ASSERT_EVSEL("wrong implicit exclude_GH", !evsel->exclude_GH, evsel);
-	TEST_ASSERT_EVSEL("wrong implicit exclude guest",
-			  !evsel->core.attr.exclude_guest, evsel);
-	TEST_ASSERT_EVSEL("wrong implicit exclude host",
-			  evsel->core.attr.exclude_host, evsel);
+	TEST_ASSERT_EVLIST("wrong number of entries",
+			   evlist__nr_entries(evlist) == num_core_entries(evlist),
+			   evlist);
+	evlist__for_each_entry(evlist, evsel) {
+		TEST_ASSERT_EVSEL("wrong implicit exclude_GH", !evsel->exclude_GH, evsel);
+		TEST_ASSERT_EVSEL("wrong implicit exclude guest",
+				  !evsel->core.attr.exclude_guest, evsel);
+		TEST_ASSERT_EVSEL("wrong implicit exclude host",
+				  evsel->core.attr.exclude_host, evsel);
+	}
 	return test__checkevent_symbolic_name(evlist);
 }
 
@@ -2593,26 +2598,32 @@ static const struct evlist_test test__gh_events[] = {
 	{
 		.name = "instructions:G",
 		.check = test__checkevent_exclude_host_modifier,
+		.implicit_gh = true,
 	},
 	{
 		.name = "instructions:H",
 		.check = test__checkevent_exclude_guest_modifier,
+		.implicit_gh = true,
 	},
 	{
 		.name = "{cpu-cycles,cache-misses:G}:H",
 		.check = test__group_gh1,
+		.implicit_gh = true,
 	},
 	{
 		.name = "{cpu-cycles,cache-misses:H}:G",
 		.check = test__group_gh2,
+		.implicit_gh = true,
 	},
 	{
 		.name = "{cpu-cycles:G,cache-misses:H}:u",
 		.check = test__group_gh3,
+		.implicit_gh = true,
 	},
 	{
 		.name = "{cpu-cycles:G,cache-misses:H}:uG",
 		.check = test__group_gh4,
+		.implicit_gh = true,
 	},
 };
 
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index bed592791268..f1e786e52d87 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -4377,7 +4377,7 @@ bool evsel__fallback(struct evsel *evsel, struct target *target, int err,
 		evsel->fallenback_eacces = true;
 		return true;
 	} else if (err == EOPNOTSUPP && !evsel->core.attr.exclude_guest &&
-		   !evsel->exclude_GH) {
+		   !evsel->exclude_GH && !evsel->fallenback_eopnotsupp) {
 		const char *name = evsel__name(evsel);
 		char *new_name;
 		const char *sep = ":";

base-commit: 844a98d864b61f0624624de4042f140c0b08496a
-- 
2.47.3


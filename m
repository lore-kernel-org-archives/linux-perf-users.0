Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148539;
	b=4D5nggC/g1IrV5TZjonNNTwRXgRx39DlmhNgq0avP47ZiqXVNCsB1GhuD+cuZR2ROUsh
	 HFJQDDqOD8IQY37urCWjFMyTN7IRmcozxFgo600oXnpVQRvKG5uok+VrNW4WGtvC40KZW
	 iFo5nk6/DXZAZsitHUCk0NaDIonz6hpgQNIym+4AmshGgLaN7c1QQkaEtlelQy3O2vkQp
	 3+cBzaM0UVEYCDVnhI7bA3oF+LKhqAtxXpJYXKxQz3ReidzDCrpINsW/V62BOKY9sX5qN
	 5f66ctZK9OOIaeDRNkZ8DfuLcGEK13StIOFky5erqZeexqMgaKrz9WLRi26FYimHHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hZyyzj8k0Xsy58Py4Ifs6y2RyQjng3brEiHVcCF8e7g=;
	b=wWqlvCn5bJXGW9rcI1eQD9/VoMcOfl9wTcwV71eLv/OjGpymCD9UP+gTTQKNqMX0N/92
	 FQB41LsYpEnBwvYXVoB+l31r5VJ/HAwou1dwLUYH2gqYAB2SwVSa0owASzTubZqYL3+gK
	 euV+2RGxJIBPxknXLY9Fv2nXQL52aAyZAnbUnHpI2IQu1ZqzwF/aMcUD+7U9lb0IBm/CX
	 STtZGG4myqv1r28GhPoqOiobH2rZhZjJCPR3EjqGTL05UbpPpGMdyWxZol+QFhR8sq58V
	 CZZz+bad5t6gG/1WzjWp/QwUwXNYQSY+k7CKzeeDylOr7fh7zweTlt/38XX91bnkBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk6OOVF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F4E606A31A;
	Tue,  1 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk6OOVF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3D91F00893;
	Tue,  1 Dec 2026 18:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148538;
	bh=hZyyzj8k0Xsy58Py4Ifs6y2RyQjng3brEiHVcCF8e7g=;
	h=From:To:Cc:Subject:Date;
	b=Yk6OOVF+18m7Plz8VHnM42BIcglEW30t0b7U5VG/BTISjUM05LCg2Fshy6u33NWcJ
	 BSEaSMv66oA/8tzSjxhvpr1QmcgODahFdIN24TIsfBXyy7bBDUFKsvWL5Izs7YDnI4
	 Uc6a+RBwZhukXdkOUu2oAXzQ97Le4nPwJvkHA4sJ+1dukO/SwSDIrlnn4KHjV2SgF/
	 bg09AK16cmbL8zvH864phPeln6N6DrrZgY/SAxoS3U9NEYk446GFqHDAwrsSHGpmGL
	 2gSdBXjQvQY5aXoiB1hhnDhpLdbW9UeuypIcqu9h5jxZB/s69bg2cTrb0+5WsCbpNn
	 Y4P163GkuA53g==
From: Sasha Levin <sashal@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf build: Do not print PERF_VERSION with make -s
Date: Tue,  1 Dec 2026 13:08:49 -0500
Message-ID: <20261201180855.740952-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

PERF-VERSION-GEN prints the version whenever it changes, which is after
every commit when building from git:

  $ make -s -C tools/perf
    PERF_VERSION = 7.4.rc5.g253f86660c1f

Leave the line out when make runs with -s, which
tools/scripts/Makefile.include exports as quiet=silent_.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/util/PERF-VERSION-GEN | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/PERF-VERSION-GEN b/tools/perf/util/PERF-VERSION-GEN
index d7dc7c28508c0..3ed30e85ba94f 100755
--- a/tools/perf/util/PERF-VERSION-GEN
+++ b/tools/perf/util/PERF-VERSION-GEN
@@ -45,7 +45,7 @@ else
 	VC=unset
 fi
 test "$VN" = "$VC" || {
-	echo >&2 "  PERF_VERSION = $VN"
+	test "$quiet" = silent_ || echo >&2 "  PERF_VERSION = $VN"
 	echo "#define PERF_VERSION \"$VN\"" >$GVF
 }
 
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685427;
	b=pesrZadSEV+b6JlOAuOzZ440fS7P7yjzBQHdD85mqt6ZCUBOTbghNvEF6U3TBOEBLnAr
	 +P78dKC2idD6RWB9B1PQuE3yB7iUDsSpCTQNsHhhG56MKlZBpx+yeo+aZrdhEhnV624hJ
	 RJP3dKdlWY2Pq1356ExtxxLc4LF6y2zPOLVgkj/Qjy6gooJeT6QdKkUVIM4zceZO2l1ww
	 fjS8BaO1QMcxEldfWNV4tbA33vyV3BzT/u/PGXCYJGav/S8okzR1knUdB6h7nlPYw3T6r
	 RCoCYk2F/X2CziMWBmUl1zFMIGg1IxMO6bYt3AYt8AippW9kHyvwQnD0SsQRMfMXxcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
	b=KqTzXo5wUFBcv5KPfqSseqD+8JvmqMsU3mE/a531obWxD+yWyoQFnRjWpbtISMPESopo
	 k8ack+gC5zOhYL2u+PHLYErwuRYVxWmPIfvU30cPgqofgn3mtn4vQ2DFiU/5s/fN3eemB
	 diUyvZaclX1H9EfjSZyRep0mhr94eUxaOyMCghOy1LBljSUmkme5O63KRj1QNNPgSoNpo
	 Zt0ZlE0tHzERg3R5618NASj2YoSO3/unWhnL8/oCbjorAYAsDZEC0tYa9uo+xDHwcHPRm
	 HRh7+wZ9HGQUt5g1/a46BeBRdI4DwolXlTEH5eTr0Doubw9258WzJh8r5GTFQOSX4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMjcpQax;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458D3606A339
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 13:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMjcpQax
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1465631a91.2
        for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 05:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797685426; x=1798290226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
        b=PMjcpQaxdDDxMZerASWuxFmEDU6rZE/IgWlGu3Syu95hENwck8A8NgMIrzUCUldLMD
         11z680sGDFZq/xZuUq5Li1j0myIZGcG1IiK1EdPV9fSATRDM0cD9VX9DdzibQCP6KktP
         2q2i5Ys3JWFPVvRgaG9ab10Yk7hqn7LgufF3Nfrs7Y2ij+I9WWIAgPfhrFMxGe6WzA3e
         q+bRU6PMAYSBMiL188/ut2EeuBrQSRtEFqHBz4NnRSPAu39bzQeVkBHD0NgGG2cNti6e
         nIxO9wxfluhKiYGVt/z7OV+xqYbI2DHIE8n2gkn7v+PtxGDo88LHk4IG//KRm7rsh+af
         N5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797685426; x=1798290226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
        b=nVaHt6SXtSFd6pRGbsREBy8cl4g4+ptY3qSZDQ01V21pre4Ht388rbvAy//eIGEP3M
         f1Rc9S8vlU90XYRbp8fq8OcU4O6ZlmN/QqpyPW6IOUJNJYgx/r8RVVeXbaXI5gqxu/EH
         J7TMEiX/sCuaRqGSfgaNX7Wf+xi+Jzh/JfbAkUsXllW0QQfZbxL9IJB0r4MxZT0i+7IN
         09gZulcKvoGMkYc31ScV8WkT75qEPG5GxIIL9uzY1b+u8c7kVwR7hgsNZe1BqHd3fUnR
         bxL5eWb6gspXzrZNVljnhg1adWs8lGb2ObPw7+Ms9KfSxn3q+G2U1IM5/iFZB+kj/s0G
         dn+A==
X-Gm-Message-State: AB4q+uHfUi6fJLHmpAWHlvBlCohLoLfSL2lFOg7gqUlns6DMIANvu2KF
	5SetVhG+TPsRFO/HYELtV0ec+YVLGOONzfg9dq0kV/320KTPUqWTE2+a3a+EA2Lf
X-Gm-Gg: AZFdTZfAXGQhglkOmOafwqelwUPm+53KHsie3bHLmCZnhsjsKar2LvpsI0BbzfsDjT9
	QemzpGJPoJSOINm64jW/UFbrzwa21DgMFMwGaAm8pOjsJzBtc41dRww55WWNc88pluAKrUPVfWh
	RNjOL3kHxZoLabp433SnsD57rgrUJPBvm+vWzXPbBQBIIDolyeGGRPV/ki2pj2RcqOfGebskvaH
	lostkpJPhRpEjHZnUPQgP9olAawLHVx1rLmruDAOGVN7pl52THg7lBwr5AT7zcRVXwy++AL3Gt2
	wQ+TlFXD2GvSQCF1u87A8Fzel19I1IWJ6rQcKFp3k7mhdinXux8MKv3/kck7cjJwY6YKFzYpmzH
	iMpGwPi1XDsmfWsM+Wu4R+GVm0iEtaW9vmyMI5j08160q2a8rAD+inmxKwzE4uu2WT+rbYLHHz2
	Wm5ZIMQPDRTtSyPib7FUGHTszZFxNjOCG8Fpg56YHGfSWNoK3myQaBxCPsFMN6jQCndY88SzfMo
	tAHLP4DdHZgnuNfl7FCWYDmQp6DHnXignxyBh/B5AVteH2+29ugZMNU6a71VZETVPIJfG5AyrKN
	Z9jH1nsMvO0h1oYXEUmRYDpN9fNcgUnsjvkRVQ58vw==
X-Received: by 2002:a17:90b:3841:b0:3b5:81bd:3050 with SMTP id 98e67ed59e1d1-3b9b41bfc85mr1282733a91.47.1797685426228;
        Sat, 19 Dec 2026 05:03:46 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1311290b3a.26.2026.12.19.05.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:03:45 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v33 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sat, 19 Dec 2026 22:03:36 +0900
Message-ID: <20261219130337.3527051-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219130337.3527051-1-takano32@gmail.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
 <20261219130337.3527051-1-takano32@gmail.com>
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

record__open() retries a weak group when a member fails with EINVAL or
EBADF: it calls evlist__reset_weak_group() and goes back to the start
of that group.  A member that cannot be taken out of the group, because
arch_evsel__must_be_in_group() holds it, fails again and is reset
again without end.  Require !pos->reset_group; the reset sets it on
every member of the group it walks, including one that
evsel__remove_from_group() leaves in the group.

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v33: Rebase onto perf-tools-next 05ea09167e4e.

     The tpebs ack handling follows resp_fd and tpebs_mtx, the perf record
     patch is now only the !pos->reset_group guard because
     perf_evlist__remove() updates group leader and nr_members itself, and
     the perf stat comment no longer cites a stale nr_members.

 tools/perf/builtin-record.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 14ed5097b0da..6b3d71103370 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
-- 
2.53.0


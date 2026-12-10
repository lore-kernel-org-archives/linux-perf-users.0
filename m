Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890382;
	b=bv/GQcvDIiz/6ta9imtLIojSPZRyNlZwQy88jlfYct4R8X9sN71jfcFVGyiflxupd/e/
	 /9ZlXyuD3nmL8ZOB8KrxFR6rRdqzye5TbWY+0FhjdwYCpaCJCyxi5LFyvE6yEdUZM4WXo
	 qw5ivev1ONOoteW2deeA9MD2tSMirZj7DNK2DVOxi0eZcsYTWxVcxN9LVdFpwVrGbR3L0
	 hLE/kOEDCPxJA577uM8ObdyaOyI7XG77OJqenykA9X3zUz1YnNLlexf0Kim+QS6vEDzXa
	 9vRhZihZns2WS/UqzBy8ccacdsKZBcQKgaZsSr+yj8KW3dh3totJfsXx30lLg93G2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
	b=vJoOkWSc16c0Vq7k2mGpE/29uyt+oMxaEqKm4EULSk3GxMo99AHjfFPDgLGL98YRpWU7
	 QfP9guv+eVjcboBbJMJ3MT4X9VRMoZvnsXlGNdVeZ/zpgmKIqblhOqltLKTzqp7zhLL4v
	 iSL6rGxcAFUEdr2nwYkrlz1A5jWBk2vCDq2tL2ZaSQfHO2RXGJmCDc3ET5LfF/mOlvtTg
	 C/pq6/RHVtzvAz8iWI7ydDlYAwLz29bKJC2JbMnnCa+KsNSQBEnYARnAm01cL3SPs6wJc
	 uINCXEgE4xF5w0b7MgX64Q4kqd0a/M3r4QEopknjQ//XYHrvHrLzWF9lI2nSl2XTzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNoQC4F9;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1738606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1738606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNoQC4F9
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce1703db2fbso166908a12.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890381; x=1797495181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
        b=tNoQC4F9zqh/DWdf7pn97DAzqyHi6Xaa4NoeRA41m1J8i7r1cRPnpzlFmuAnNL84+b
         ulcZ0jqA3VDklWQx2Q6TUorjW0ZDiBYk55hOQM+PjwikRSmvudYOib1N39lGz9Lio3Fm
         FUM7g8133s5cxu/8+Xw1CMcsENh8ANsTeXKdPxSY72JBFYtEVqlc4fSlZGwYqE1cgSUR
         znxD5mGcYyrCuIOjjN/JJ3b0B50Tkfow7I1D19+cPe8/fcgnKI+muCaWywBGGP5aV0Wq
         IKODLTh8omYgXgkK78tWVkCdIC0QIDpGjTsrHb+1DRALI2O+cFSTeJYxAhQou5KAyk+M
         GxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890381; x=1797495181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RqGv1Oxv4n6X/F9vm5zUmVU6DXzmuo+O6fTj/REX1E=;
        b=Ksu5AFrMi+Sp6GKe+IX5JhTyR+56xifDF9ZgSdwfkf8IX3B8FnHzrAjJpSA5/Dc+/Q
         e0uYAqOaGO1INcvdZzTxbeNxAyBMRcmcC0FDsjFo2+w7ZMhKGgej9o9Yj1qPkHMWccpF
         GXW2Pz42QinsK/2hT1zBL6o4p7j3pDz27jnSPn0v0uvt9Yf3fIGZb6aFZN3J4C6U1XCz
         jM8IxaGMbuQ2rhjQdaAWUMLptP27NN7E/OTjXmv6ZOTDmmc8bz9K7/gzFckaP/h18o72
         dVCIE4O5pi9VteA9STvxyHkoyNXKek8EugDemWbz7+zIPh8E723PGpozmiDRcFi1QLye
         9YOA==
X-Forwarded-Encrypted: i=1; AL+hErH3okH57W9rHEmWSxV94YjR4e0G4wET/KY9YO66VhboVt5acr1lf+0H6hzDv16jOQp53XzznY9uEchGRm5glgc0@vger.kernel.org
X-Gm-Message-State: AB4q+uExhTvTUMiNOQjJA7tbELzxvdekUjWHSmZLPHS+xi+DRc+i7rYo
	NBFyp07GoRUxmJewR0UiQVIxI+vtS3WNFv4omda6o+W72VTwHHxshEO2
X-Gm-Gg: AZFdTZc0oRAJHUsMnYDU/x+/ahDEQCNftxlChstuCYqyLNBRU83DyS1v6Esw6g/ejpm
	G1EfK7alrBZVcZqVMHyJAHv6REO1FnlTAvDgsC0O+dUieI+pGuLh1q5rz2wg5xfMHaRBYiFtWNi
	u++15Xp6eOA1pHP1ilP3tG3/h671cLtdI2rHOT8d+nGgDYPyine/m7UvyB8v7sN7iUeF3PMEzsU
	2soiDFYL/xfg8560CvjHSllnwONFGy/ouCZ5rrBHJf0qm6qTHoMj6N/WuDF6mN1/QJP4n8VT2TK
	PHlTT0L7lqTURfDF6GWZxcITNzG4JS2beo0TGyEzy8fym/FugdyybplfZ+W+3LVXs3DcBhWTdfA
	T2V1OYIYPCDKLyOkUA9hVbK2HglU5XQH0ubtENNbvgTfTjVOLN0vGj3Lyd49VYT1dVohaZbxP3l
	K1Q/BGYsEMhJht/hv2R4sVj/ytx4bUhuO+E+Hb6KN9+qfpA/UtdgPGEWXxzkApBHf4BvLcodXsf
	UYpkPJUchroG1FCRZTZy8gjeZXE7R9dMxw33amRxk+CgKR+k1wuhTjy2vMctUa9ZFr4Bp5gPk/W
	SUYthtKY49SNf4LMwL+oWs9MWM1/faeZkokerfkPza6kZ0m1b17WJ/TM48j6ewRyN7GFEbExuYU
	BcA==
X-Received: by 2002:a05:6a00:b41:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8e4fa14762cmr5217059b3a.37.1796890381210;
        Thu, 10 Dec 2026 00:13:01 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d3ad2sm3312487b3a.15.2026.12.10.00.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:13:00 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Ravi Bangoria <ravi.bangoria@amd.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Only account newly allocated mmap buffers
Date: Thu, 10 Dec 2026 16:12:49 +0800
Message-Id: <20261210081249.3533899-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Reusing the existing ring or AUX buffer must take another mapping
reference, but it should not charge user's perf mlock account again.
Beacause no new buffer pages are allocated and the charge is removed
only when the last mapping reference is dropped.

Fix this by removing the redundant accounting from the buffer reuse
paths.

Before commit 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()"),
the buffer reuse paths also ran the accounting code, but user_extra
was zero, so no pages were charged. That commit moved
`user_extra = nr_pages` ahead of the reuse checks, causing those paths
to charge the buffer again.

Fixes: 0c8a4e4139ad ("perf/core: Further simplify perf_mmap()")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..a3f64f938943 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7344,7 +7344,6 @@ static int perf_mmap_rb(struct vm_area_struct *vma, struct perf_event *event,
 			 * Success -- managed to mmap() the same buffer
 			 * multiple times.
 			 */
-			perf_mmap_account(vma, user_extra, extra);
 			refcount_inc(&event->mmap_count);
 			return 0;
 		}
@@ -7453,9 +7452,9 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 
 		refcount_set(&rb->aux_mmap_count, 1);
 		rb->aux_mmap_locked = extra;
+		perf_mmap_account(vma, user_extra, extra);
 	}
 
-	perf_mmap_account(vma, user_extra, extra);
 	refcount_inc(&event->mmap_count);
 
 	return 0;
-- 
2.34.1


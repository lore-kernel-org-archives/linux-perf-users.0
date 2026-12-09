Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802898;
	b=BNe160NOhr1nIW/5G7PqJOIL0m/JVzDa9eBIjwisZCE7bYWk3dAyen1ZoSXAnmMgBs5U
	 m+gmjmq7mnHB/TaS43gdzII3Z4zIV8Rb9VQOAcdBfKOYigSGyz9EUPuOD1qGXP0I76neR
	 Fzk8UxJ4q9RGUCoUobxN+P1Z7TMOtNINUVwPqiEU27Irrnq7HhuBj4wUFJsqzjhTd8n4E
	 p+A9NY56yoB8AcBp3bh23jNBxNOaAMjverbfnb68e14BuZSk+qvSAsN2A51WHQ73KEE0y
	 McN30FsCrMcm1JSPV1xcE+CJmkjcpznOvAfVMCRNK5odow4KdEu0Ap6r6o1WlgDbzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
	b=Bt8MTC4PTB6RUDYU3LJ/dG+HFmh/K1MMDGHwix+vnyKhdwJY/+4d8aJkoB7q09yfuRis
	 zvs3vl3yK3OgzYKlf1dgSo/b5JIkocXTqoNliMCRJ7n73xHe7Guk+xFuDUnSZ/UknpYtP
	 g8h9BQlK+1F6RRIE7HSVcxdizAkNAd8PUDEehDIVvgHF1LIZTCTz5qPD/mvhosHU/jXv/
	 tYv9NXgs/qJcgE2lo6buA40s1mXU+0fJpeRjRLj4ZmLBbMBCqFCMnsIv+8BqYKLmKgVqs
	 s0Iwo7JOZhoBukphmNT2+oTPI4UJe3gLbsTA1pAFAKt/uC6MQ9fgcoi9wN2IDXCxE2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXbW7AcC;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E908606A32F
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E908606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXbW7AcC
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso2090035ad.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 23:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802898; x=1797407698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
        b=MXbW7AcCvos9JsjY4PmLNjGsOwgLQAgtx5xcyW7NBSDjfdTF8LEADkcHwkbIfPlcyZ
         FuQn11MvwkRg+6W+5jYwzQ8Y1/6yr6WcmT+2usd8zxGarcyvXVsIyl1gpStsq7B73Sby
         5lRXICTIxX7EBI/3Z/yuqmoJIKKwov4df0PkS9T0LZK4ytcfgP+xy0jalGeMBXE4D4N3
         KwbIEixaOc9YECGAFmV8Qi/MGwAa7sq4kVSaAy1/JXAoau6MBD78++vr3hnAJiItrZ/O
         H93wWwOAp3hdvA1AUPbwUm7tXwmbg8QTMX23lVPI2fkQNXO5d1j22+EnKId+RBwV5Hmk
         vCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802898; x=1797407698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
        b=ECk6kNilyXopelqA9+jlmt8CntE6UbYLer28F8Jd2ms/txO3ZHbNGwC37tIKIctfkL
         cKDB04kgqFBRyeoqOopqHJn26yB/5R+r6Gvi0PqecwBjqahAV3mZNGF7aF3uO7d/DToE
         8wnVON4fFg5gyna+gaqD325oSO2kxChwSIRbrci4bpsVGbeJuPKbPiJ9EhOes001XRp+
         ph8vnlqUtoV3yhh4ghHRBFbywhJN58lGazznMfI2ynShKNCUTCwUcnnk/7eauHA5LQxH
         v5sPNriLNUmYqgbIbNqvBnca1LcKa+XYWcNsMDGfQEpVx0ZdLiumv7hLvWL1KUyFLh64
         3uLg==
X-Gm-Message-State: AB4q+uEPKUWP/Jda32/J+BcCUn2yPT3hTmZCmTstqozZz37imsrBgYeE
	+eXdwiqqZU8zhkVMWFVnNg2fGequYcF8+Ve2/59vuFjiSwYtGddGZpnq
X-Gm-Gg: AZFdTZeHZG6yLmeWplQaspi+CLinRZMbrz8cVc0lPzWq7w7SHwGEtcGE1rYYpsMDrR7
	zoLA/RUSnnZC3Gl0d6n4hAaj9GZmtwheEycpv/QFqyqaR38aT/5o9hZMhCnaz8uEBhP/GWp/Vj6
	cIY/DktUVUs3vPWqZ1aBTHLpI0m/I7M2p6BYVD2jS5ei6CPNUObxdShn1uCpuLEuLGU41tXE/Vl
	LDGJB15Xb2FxdBbTGnfJA5xi/KYcuDDxN46tn79kRwaFDFvpRMF1So4Uw+XwXgEFceJLcEHGCJ0
	N+TBBHZhjFcmhIs1N8L3BjO6/AvWfQO56hxk0Y4RQI/NG3/wutN9+lpWjLmBEnaL8GuOt9i70rn
	sfotq24cYhpomxLKGO5qQxaafPm8qUpRBog/DmKVBzwlf/vrCBO6hWD97gA87eMNHoOsGn5wGmW
	SAE77zLenAVbjWnM71bVtJ85fOU80IKW85hNlUCGr2EM4bzna+Zh7or5cOXJYSoU181Lk6zbUA+
	sg0jeJnJVbuPQ8CQM3IO8eDiDDNCji1eZ8WH35drNFWnE8x0UkV8mHOFZd66X+8+sxYKDrLHgym
	U2Xi3cH897Ak6xE9jsQoycOMQL53DloYv2dIqdBeWAoQ+m+XmVROuzhn
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr2359507a91.48.1796802897806;
        Tue, 08 Dec 2026 23:54:57 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c40cf91sm10747835ad.70.2026.12.08.23.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:57 -0800 (PST)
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
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed,  9 Dec 2026 15:54:48 +0800
Message-Id: <20261209075448.3467363-1-wangqing7171@gmail.com>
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

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

Match perf_read_one(), which reads only the parent event's lost count.
In group reads, fill the lost fields only from the parent group's events

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..5a64d4c18826 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6172,15 +6172,21 @@ static int __perf_read_group_add(struct perf_event *leader,
 	values[n++] += perf_event_count(leader, false);
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
-	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+	if (read_format & PERF_FORMAT_LOST) {
+		if (!parent)
+			values[n] = atomic64_read(&leader->lost_samples);
+		n++;
+	}
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
-		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+		if (read_format & PERF_FORMAT_LOST) {
+			if (!parent)
+				values[n] = atomic64_read(&sub->lost_samples);
+			n++;
+		}
 	}
 
 unlock:
-- 
2.34.1


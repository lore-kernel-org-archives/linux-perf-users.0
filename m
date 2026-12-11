Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013370;
	b=Q65SEF+0LUGPxfF0CrGuK6G9BgWpuPiXwDyZEGVv7Zso+vukerR50YU8KGZd4nREvvBQ
	 btjA9jQdE6aMLArEvEkJOJFcjRRVZsQp4QJTcLlorGbRCKcM5vhjyYTJKtcAABnKIW3ws
	 lX48TMa7bzBYwqS3Jx2gM1YGX4OU1PnvIdVzZA982XjNpJdhCOwp4nJ5ejZqSJG9g1JHK
	 5RP9SGgptrRNM7ALveRxoBtEPjibTiqEvHrRZzH0s/XLfuCf2mDJUdfpP3+KtO4D3yHSS
	 LoH9gbG3R0WZ6GwaNjXuofiIU5fHHpYwOs3mAsBuMcjsKCumWqtjqNwI+z2GTAE+4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
	b=yOkzq+DEKn2uEc0iifLF4qYTl3qVChEXKKAdUbtpKyDgR3ATkuSESRykDGb6wuxkqDpG
	 6BdotRls/ze+w6Mt/32DYi2O+fqAdERaqUhESfTNxb1XE+o41UQmoQAGKqr8yeoilSDWw
	 IruuRJ3UaUn5B5AWyde0ES/gxCH6MK8FgTHv40/FarAp5JRgDf6zjq10nUsxGIcIzuJL5
	 JJZNU5paVfep8jydE/1sswPByjno0VCRPDFoUBCo/eC3A2+vEezgfFITBN3E8Hti4XZ6C
	 X3BoOpEdZ2P91XvnVhFlis21UmsyqTwqgeZlBBg/+wqmcWOqW+stzcIvTZKlHulIDrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1D060A5BCE
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1D060A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BU5KZWbs
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cbf700ddccso1089741b6e.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BU5KZWbs4nMY3QkIM3E6TRnSI+JTVvLEO/Fdc+2oJNGe3PfFuxSZighEtGlsvWGAIC
         9UVivN84BtxICs9tU0kVFth+slIQ77XFtkFiGQcYUFVy/Xu1K16+E/Yd48X1ft9YfqAq
         TdUqwx2mwCeP2RA1hORlB2gR5GmiZz6d+ft63ZlC5RnirY1FMx6HjlnZohutq8nJZPdC
         s5sCYOlBtQHbkJRmUGtIR8nIwDC9aNd61PsH8Ix9op5STJlIu5902BD+tTF95mOpcc3/
         sOPtXj2dZ0xXHeN8nKIYeUNpxCeH0S8wh4kCfXgoeuQAtSpkPfmoJ/3O7/7gqAcgUlQ5
         lemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=BruuNext2OUMvAiEpEd8NpWkR54Q0W4UuU0iMbLefTEcSvqL02OinBgWzFgww14PVK
         B78bT3glHWMDMVW4ochDb7j6MvQDp2xjdiTl1PN3elWSJOzL1CW2DxCTipfL001bCzVH
         y60cNfzjrKNIfZKyqpkg6e0FU+P2TTIBMJF7rxYPnc88LpEO3RT6jJWjK29t5sP1D37i
         jtOI1FzoJr/9/S3ka396ONLsW0+V8UmuX8bApfn19NJN4EzANU/c/DkxZjuf+hK3fmUG
         CKFpjDZH2tKrTO2tYvBeRJrkfoN3qfLUWqHEWEo3oDvECyn1x8cZ7vP/Xe+0tUGCfcHy
         PcrA==
X-Forwarded-Encrypted: i=1; AL+hErGpqKvm5HCy49VIhxG9XV0s8fERzh3zbVnuIuw6iZiDt+AC4vaYK5d8ZSxkpnY4KbJp1txngD/vfa1Tmfr6MO/0@vger.kernel.org
X-Gm-Message-State: APuU4Z8JoCsVlhOYKUwiYJDHmj0GHzP6+oWV86PdGbF8QncWoaLkiaPy
	4cg9zoa+G0X//dBJv3iIQi5ytyI1Yf9RYrygoY7WnRwNR3GVSIIfq+e+gvQIVbcrfmSjp+wzvQK
	23ooDcmNK5t+DFq2/juyaFCAmhA==
X-Received: from jagi16-n2.prod.google.com ([2002:a05:6639:50:20b0:624:4bba:8ade])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:57f:daa:9b70 with SMTP id 5614622812f47-57fc62bc0c5mr4102304b6e.26.1797013368337;
 Fri, 11 Dec 2026 10:22:48 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:16 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-10-coltonlewis@google.com>
Subject: [PATCH v11 09/31] perf: arm_pmuv3: Allocate counter indices from high
 to low
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

MDCR_EL2.HPMN assigns low-index general-purpose counters (0..HPMN-1) to
the guest and high-index counters (HPMN..N-1) to the host. Allocate host
event counters from high index to low index to minimize collisions with
guest counter partitions and avoid rescheduling host perf events on vCPU
load when enough upper counters are free.

When allocating a 64-bit chained pair (even counter idx - 1 paired with
odd counter idx), verify that both idx and idx - 1 are present in
cpuc->cntr_mask so an odd HPMN boundary cannot allocate a guest-owned
even counter as the lower half of a host chained event.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 9ce915754b0a5..667ce27d2347c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -957,10 +957,12 @@ static int armv8pmu_get_single_idx(struct pmu_hw_events *cpuc)
 {
 	int idx;
 
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
-		if (!test_and_set_bit(idx, cpuc->used_mask))
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    !test_and_set_bit(idx, cpuc->used_mask))
 			return idx;
 	}
+
 	return -EAGAIN;
 }
 
@@ -972,17 +974,22 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc)
 	 * Chaining requires two consecutive event counters, where
 	 * the lower idx must be even.
 	 */
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
 		if (!(idx & 0x1))
 			continue;
-		if (!test_and_set_bit(idx, cpuc->used_mask)) {
-			/* Check if the preceding even counter is available */
-			if (!test_and_set_bit(idx - 1, cpuc->used_mask))
-				return idx;
-			/* Release the Odd counter */
-			clear_bit(idx, cpuc->used_mask);
+
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    test_bit(idx - 1, cpuc->cntr_mask)) {
+			if (!test_and_set_bit(idx, cpuc->used_mask)) {
+				/* Check if the preceding even counter is available */
+				if (!test_and_set_bit(idx - 1, cpuc->used_mask))
+					return idx;
+				/* Release the Odd counter */
+				clear_bit(idx, cpuc->used_mask);
+			}
 		}
 	}
+
 	return -EAGAIN;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


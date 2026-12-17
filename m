Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481727;
	b=s2urHfBC6JM6Dw79Ft+i75He4SmMKzA4LSqRkVtjMGtMQyB+Ud6SBTF690p3B9aVcHuH
	 biAuggTi3BN6SSZHrydCuzQTjxFtQMepQElmarfLpHOFCgE7TO9askV4V6OwUOTj4mEZq
	 vl6YlykTiczhC1HLLfuKCXKyieWA1Tatbn93ppAbbmia3aPqNakFhY+XG4QvbrMT9yQMb
	 Hx0pIHyGqui3IIlowB/vCfPYXNHLaQeO7ivd5gMujl8UbGG/myiXzJoikWEPTc9hDlnTm
	 v1BynPnYNsHL15LvyAmv2ShthH+JceyRMWOKB8MrOSKjTkl7XX5uZNcRxEHtGmrfFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ze6I3Yn1ecr/Bok3njijosQAbsqthG4HMypnvZsHP6k=;
	b=uuxBBGgt2PMdVJWHrP+OGainreAMWQ18c++MA4m9JeZpvDLjTKpYmZUkoaHRv1hlL7fd
	 bWTcvL9L9e7z+N6WXEsUW7mcFow0dvuBqxASqd/Dibyh5wgVbbakoButNaTu0rRIdVuDu
	 trGJuNOK0ZWUkmx4FvEi+o326blxsOi5iWf8sxXmGlKsbnGNbG0Qdfd6deP4aH1MJ6+2l
	 2qVQ0zPHh1KWBtsDhVUNKL39Z7wZiTmQQfu9D6DHQw7D8p+SO4d4Bm7SSpZnZ3yxviP0w
	 0pqD/+o7VldnnXxd04n4C9P6U4BS7UAgYu3kRO/atF6dko2lK1zrRPB0v3zuXsUeW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKU7LLRv;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F73D606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F73D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKU7LLRv
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so193647a91.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797481727; x=1798086527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze6I3Yn1ecr/Bok3njijosQAbsqthG4HMypnvZsHP6k=;
        b=KKU7LLRv0KlUO7BWwV2VPc+XVuQDkcWzv7r90/+n4Npag/bZ8TIOyMzkTj2sOO36WC
         SeZJE0KqJhEiEpcQ6qbvOy/BEWzNIzr+I9t+xTUrYi04L423n3eSuDTyeVlVdVmE5e0w
         EdGawGsOeDw5ZA+OCrJxq64gPa6ky8C3A7Xe5PcLL0+R0aaRxyhE23HLD8/sSXMD7Qep
         Lc0hR3kif8vJ59b9crh2NXQ1hoGwfWRxSUkgAJqj1AViYRSHEiqfnMDe+3AyIvFqBY8J
         PrlHzTkT1WK8uQHy2DFmMnUM00LpJu2mOUA80jdMNiDSJSBhOIyDJxoyiO2mlrH9VTRJ
         n7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481727; x=1798086527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ze6I3Yn1ecr/Bok3njijosQAbsqthG4HMypnvZsHP6k=;
        b=PXazOWoTZgS2+HsEAhPNq5nUiPsDmggyJJS0FXsJos/EhKqFyBIYMVCDaMsy2rKh5P
         BaeF69Xlm3+Wm0cC3VyBEflc5bQnDA1fBecGbSkT0VAca1kWdQbTa0v+SocfCmqSnAea
         ONXpPZqbo4cIt+20oCFEPW0xPo+9pDlSGqRowMipIAm/ctRCpjjTw6tRR9sryrbe2jxP
         775o0Ia40FfqJr8BjX4dy7hpzPDHLcCIJZ/Fz8WeRs3bHtmcdvEZIGia/+mXpuzg0vqj
         J7qTcNBUBVHkVEBJ7adZmAnSBzJWTbRLnq33tCYTTOManCBfIQ9sofoz8RGIEg/j4iyG
         kd2A==
X-Gm-Message-State: AB4q+uF9T6A5eb8EYgpPayhFuFypzLdpLJo9lZHOPfJRwe1IzCJqrgek
	I+eX1u/pge/5KYxKaq1dJHdxhcRikky75D3phjuM258VeVcm+XXYhzHD1dNWmg==
X-Gm-Gg: AZFdTZeRlMXLivOMmfyF81H3RoZXRVOHHr+Z2O00mZiMSEs0sLNYJdTUukAPHinIB93
	Rm9BbT5XExBWD0CHGVoXt5IAk73ZccQxtGyBctEYGnk9jmQURauKEqhb7tIFeIZr0/qFi8O252P
	yoiynAdzYxa3kbGfJ07ZAduNIb6qi8+5x0BX3KM9nId8oKIWEQGbFH2/EB3nqU1HMFXZtn4Rbs0
	x+f3SAhXtzIsQRR0nWptWK2Y5gXDNLBSFpGj5ZZhHKFedIigspZjmoqQ8ew/+9RwASRb0Zo5kR5
	I+6VBVMjw3PudnNHzRu9CQwDnAP4gHmYdSbpLDQSoFm63y6sYQ53IC6ua5VA8he0PDgQ6FrBKDN
	hpivjqnT068ptO8xOBYCSolNGp3HsG+Wbt9EJstYc4hNpFOourYn95/7k1i3tDvXS0iFZRYQdie
	SZxRt0lv9B+4brGSusltQ29TL4np0FoCDW/r628a4c5bT4c+5vk06iOJntdxJ9JwKavdTPb2Uq4
	LBNdMGS4eon0Qn9h8FnvaB/LbDdbEOTgQSaTrTj1a+dM7H/MmYcBJ+jYdn3CRiC9fcgh9AZIrQr
	ECYd9RL/DRs53X70H1bdQMg9gtRTqj3f7OjxACBqKh/KOol+QhVfK0XPyYypjA==
X-Received: by 2002:a17:90b:3f45:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b9702e5a6bmr417265a91.67.1797481726795;
        Wed, 16 Dec 2026 20:28:46 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6782317b3a.14.2026.12.16.20.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:28:46 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v3 1/3] perf s390-cpumsf: Drop queued AUX buffers after each scan
Date: Thu, 17 Dec 2026 12:28:16 +0800
Message-ID: <20261217042818.923959-2-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217042818.923959-1-sakamotopika@gmail.com>
References: <20261217042818.923959-1-sakamotopika@gmail.com>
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

When the reader maps the entire file, queued AUX buffers can point
directly into that mapping. The s390 CPU-MSF decoder retains pending
buffers until session teardown. Unmapping the file at reader exit
would leave those buffers pointing into the old mapping.

Drop the buffers in free_events(), before the reader releases its
mapping. Clear the current buffer pointer and reset the heap and queue
state so the next scan starts with empty queues.

Keep the per-queue log streams open until session teardown. Reopening
the sample and counter logs with "w" would truncate them. Since the
private queue object is reused, refresh its CPU at each queue setup.

Signed-off-by: dong.hd <sakamotopika@gmail.com>
---
Tested on x86 with a local harness invoking the s390 CPU-MSF callbacks
on synthetic AUX buffers. It checked repeated cleanup, mapping ownership,
CPU reassignment and the contents of both logs across two passes. No
hardware CPU-MSF recording was available.

AI assisted with testing and drafting the commit message.

 tools/perf/util/s390-cpumsf.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/s390-cpumsf.c b/tools/perf/util/s390-cpumsf.c
index c17dbe232..809bc7324 100644
--- a/tools/perf/util/s390-cpumsf.c
+++ b/tools/perf/util/s390-cpumsf.c
@@ -777,7 +777,6 @@ s390_cpumsf_alloc_queue(struct s390_cpumsf *sf, unsigned int queue_nr)
 
 	sfq->sf = sf;
 	sfq->queue_nr = queue_nr;
-	sfq->cpu = -1;
 	if (sf->use_logfile) {
 		char *name;
 		int rc;
@@ -812,10 +811,8 @@ static int s390_cpumsf_setup_queue(struct s390_cpumsf *sf,
 		if (!sfq)
 			return -ENOMEM;
 		queue->priv = sfq;
-
-		if (queue->cpu != -1)
-			sfq->cpu = queue->cpu;
 	}
+	sfq->cpu = queue->cpu;
 	return auxtrace_heap__add(&sf->heap, queue_nr, ts);
 }
 
@@ -995,8 +992,34 @@ s390_cpumsf_process_auxtrace_event(struct perf_session *session,
 	return 0;
 }
 
-static void s390_cpumsf_free_events(struct perf_session *session __maybe_unused)
+static void s390_cpumsf_free_events(struct perf_session *session)
 {
+	struct s390_cpumsf *sf = container_of(session->auxtrace, struct s390_cpumsf, auxtrace);
+	struct auxtrace_queues *queues = &sf->queues;
+	unsigned int i;
+
+	auxtrace_heap__free(&sf->heap);
+	for (i = 0; i < queues->nr_queues; i++) {
+		struct auxtrace_queue *queue = &queues->queue_array[i];
+		struct s390_cpumsf_queue *sfq = queue->priv;
+		struct auxtrace_buffer *buffer, *tmp;
+
+		/*
+		 * Drop buffers that may point into the reader's mapping, but
+		 * keep sfq: reopening its logs on the next scan would truncate them.
+		 */
+		if (sfq)
+			sfq->buffer = NULL;
+		list_for_each_entry_safe(buffer, tmp, &queue->head, list) {
+			list_del_init(&buffer->list);
+			auxtrace_buffer__free(buffer);
+		}
+		queue->set = false;
+	}
+	queues->new_data = false;
+	queues->populated = false;
+	queues->next_buffer_nr = 0;
+	sf->data_queued = false;
 }
 
 static int s390_cpumsf_flush(struct perf_session *session __maybe_unused,

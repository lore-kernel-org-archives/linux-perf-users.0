Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834318;
	b=rvINmV/YhIbUYG9TC62KFCqBSex+BrdGaHBhVQcSIiU+2/HKE/iIHyn7dvLrPLsGzXxh
	 84JaZrTe4gr1V5szDpAV+sgDszSj8JcSwOgJuRV+fGvZZCbTBQzZ6sRuvMC2jqHk/8UxL
	 MYJMcSvN74UBoRyMmDTio1kDCKaHBryAkIij8ShFBh6hpfgzq5q9SZVa/BCFjmQ6pkCJB
	 FNGvdQoh7uLfy7pR6W8h21a3KJ5Q48IlsetIgzS2YGm4/T/e7v3a47qHwTbgiaWLan0yQ
	 dcrPuJhVEFPM4FwYM0Fesw7vkaMRnkTJjokbjN4aQdimdMBZI+IVT4u0vjKXVu5HHvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=Kt2aVHQ4c3bJ+6Nun9wGStBprbBRVWfR1MMqtzRNar3zvIwvRz/nkDz3woQ3JBGa2UF+
	 4xqovtyKEQk7RAJRj72/gDY44BJHvfCuFgd4GEgND2WI1yx350+CatKghzmQfKEm1iS0c
	 e6P3VefW1eXv2D1ds4t+BSrqQAiLgELTYKXnHAWWDjMN/6Z8sBbts1Wlx62q3WLs3trYF
	 ULKhYIIDdCN3CsxxX/pUSMsSgYpuUnq1sRvYbpo4yxiiD46DewvWUDUMdnJ5UfqalLVaH
	 U98xBFchMljZxirq4sdhTOdclO3QKVVmEFQh+H/i9ulhIQPQ2ky0rrFOLRnFm4kUGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C34A60A2607
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C34A60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17b9759d2so15923965ad.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834317; x=1797439117; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=f9ptOOEhSdlxhcPPtAjczj+398v/OtGi73C9wUxvW+AJXOtgQZiQR5VQwVAh0B81Ta
         nUmJXdDkEKbetEJUyFF0qaaWqDT7mN9S/qzCX2Z0LSWsl88RFm8V3faRnRMWAVeFUR+9
         ZqqWUmKvv5tuy3lYZow+dmSnc8Rp+8gHhiFw65RpNyHrxFkhHXi67csUioLi5mtgchST
         gB0pVEjk/6JTej5Uaex0Np9FtsPdkth4Rjmt4TQxpjnb5GAf9u1K7ckd5jpLwXyOZrLQ
         2n96hLoWS0d/sKfg6+QoIupy5ixzemutYdmTTUsb4mIZNAuYZZ9nI0nvIcb9dvuWP2dH
         s5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834317; x=1797439117;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=Sc6O7yOrrXupKL9mMS93wkqLVM0b5soNTUe2c2F7J/qrsX46t9WSxxZgLiVcVXGQ/D
         Ki8TK7i9IFCb2zgAKuAlR+fnBotd+mOtSL2LfTxHbQZIAqbwJLn0SYUwSQYsnay0Tf2Q
         7yG9LhbJhY6uBNeJkBdptygZsAh/8iijmrnHW2ANC+Ib4lMq/vCjmQ+86LgvRG28Re5K
         B6nqotBSM9gbY9c5EX/gBwVqnbUtPiEUlDMoIpovQOds7bW+MWhVkbg5GZIkUNK0mLHL
         +InWUos8vhoD+5/2rV+qNnj3vKS6M4uQ5j4uPeqVRXbop/OhQSDln7S259VeTb2aVoZp
         sRZg==
X-Forwarded-Encrypted: i=1; AL+hErFZeNmFNQp81T+kTeEkWc7ZhgyEcgsR4lxHVjRJQ0SVETHHmOAo0SL2Iwy9Vrz/OTil3jcMm+HKbzLclmB0Viu4@vger.kernel.org
X-Gm-Message-State: AB4q+uHm2BZBAJZFWFeV3XmIvqlLZgRZvGUAa7a+4/x7CwjXci544uY9
	gTEj7vEd5y4QJ7xcf7E2KmEcb7vPu+C1ziA4zhHDjwZ+RoBDJ3+LbBDyFG3fLISf2z2PP5XVbjX
	LGuQYCiRI9W0pDC60Zsi6cQ==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog


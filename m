Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834323;
	b=ToTwuGNnfu60fgjymifkF3G/nKBYxbtANzD0yfr9bwIo6pfTPpFe8weOVdFAzy/dEjLb
	 SY1ivDioWGxieQ0WEH0waFn+88exRwnXlwgB/w4bMXrnSAuInwYbbAjf+0D08x8ZZpezt
	 fmIBztAVrP89O93ziZH1oPOOS19vJXy8d48SOIQ4a8EisHmNhz+uS2ItcD3UjHDRk5nah
	 MCDqrCDOUw3wNjqxKkzJh9OFgqNJ98B/dFF62d/7Boc9b/n1+02muJpX6967m52GR1f9t
	 CImcQNbR9Ha9uI96Tkvof63/tHUMHo4TEEHOcdQAY2HJfQryaqUyU607gZLvA/B4SMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
	b=PYVSjV/EoBMA6V1q928DULLScU7oPDzTxTgEp9b8YdLzr79dQM1Z+7z9f4j3KR/uBxIx
	 rMHnpaiMWtyjt8wSO3zlpXmi/HhCMV13GP0Ya+iv0IehDA6qUnDMHVexmgXd0ToCZyEPy
	 cBkCGJHAyUNoVI/OyyzTZQFO7sA6CBnp1qKHz37IzvkcKM2cVGQpRKD4Lkz7ANt25cXXL
	 6wQZ3KSU0I6XeIqW49BxZgVJWxSgDkMWel4IexELxq18U8MutOOaF+2DtX0YV4vmiXfEn
	 4vpeiZWXBImb9vig+5SVaYXY7TwCmldQTygpj4wK3zbSFR29Rupj7klk1C+A3xqO6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8DB60A383F
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8DB60A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nuQEZG8g
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f4d828b9eeso638478eaf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 08:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834321; x=1797439121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=nuQEZG8gtXFQqwthMVUZ3dfnXmyUsyOlhLLLbjRlO9wBkpP4JG9QKe+nIG30zsozID
         9M7lK4Qd4dUfqTU4EFZqhvhyUdUn89kkxPWLdnnH5Qjlmuhv2yT1iuTuVAb8jmq3VW/0
         eUj592ZuuDNwe6wUmzrB9YchX/YKgXIiEzURYenfWxQt8eTqaiGtOkwzXubNsaYGnUjk
         +JoTXLlnJGipopPA5OCpPDlmRW6LevHpzo9z9qjHOXVyuR4Sfptx/1x1+WIxaPTG/XiS
         fwlpxsceRx4vlMDBXvYyM8HKR0OTTQOx5MflM3qVOJ2EsL5pgxZEEJ9mTA32Qt2vdooo
         gYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834321; x=1797439121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=2GQwcJCDcKaejCmGWrKItc2OIjAFpUfpnXRnvPKoJmcP7V970Ju/LaoniFL2IOn2Uy
         Pa/huSMf1lEDRJONhG4wJQKBEMnXkyZ81FZKHOjvCz1eDztrUkvR9sDlSIYefIIogW6d
         Ze+6uiFnpl68upPr5G6dMNaRwEkx6xbUSp6IBOfCTJJIs8qYCuiyClnDUVbVXOi57Gzo
         ymHxhZ5F+ZP9vixpjME428+RxesnWGZhv3cZD6fH4zV5Q7Gxwdn0ak/079vN/4Pqpe9I
         vHZKHPpjAhbAoIlvw+2M/GRy+vIENq65bltvsrLevlUsjNL9UzmS2c+BH5/RTbd7lh8c
         SlxQ==
X-Forwarded-Encrypted: i=1; AL+hErH3MOoR3gcPM+WyryWNhWiUNwQgG+nKMiYWC2sKs2FnzhMb/e7ovYptp5VSI51ZpTdQitO7PoVOaYwyhbPbrOCO@vger.kernel.org
X-Gm-Message-State: APuU4Z+pKeLKcj5dHZerAyZVDiJT0SN4bSGd7tK8O+1160NffPHu2bMA
	crp9M+clAaVzw2JjA1hIp6M6vW2L+cdbFGd2nQIgOtA5HCa+4sVbsuIqfJ8w9z8XOzglUyJrB+k
	85YGLry+/smZ2+2VYvTwK5w==
X-Received: from oohm7.prod.google.com ([2002:a4a:edc7:0:b0:717:b43a:e9c0])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:71a:e091:7368 with SMTP id 006d021491bc7-71c29653750mr1636413eaf.3.1796834321403;
 Wed, 09 Dec 2026 08:38:41 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:25 +0000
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
Message-ID: <20261209163830.476066-6-jthoughton@google.com>
Subject: [PATCH v3 5/9] perf/core: Don't unwind the user stack without an mm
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
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.987.g2ec0ab4260-goog


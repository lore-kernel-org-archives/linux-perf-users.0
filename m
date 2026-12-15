Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378441;
	b=qMMBb0EStM8j8ekRBsRJNuqcQlPGxbhnKZTP1Hb8YBqqpC6CRgu+2mLsDsbYhwu960fj
	 Ky8gnBxvqYAbEeIxvnmBAXjZxEMRqTOq5MwEccXakMPZqoWTzMt7dkxCIdGWfe2j9oA0D
	 4LqEVa2G4nNn4cn+WtdFr8vso9kJ66wLccuxN5qSY1Eo4/NWmekSCZ2YVltYAAETitCvK
	 NHInyJjqdefQfXnL3femsu02mD4NXPV4DlopXiJqqeAaDMB36Ks8MM0S/QK8wyERuve27
	 KgPg3bOuHr6cFzM/OJKyluEnWp3r4VEAAGaTRmezNeEWKoNLcCM4J9sYCzUgFuycxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
	b=ICp97HK3ck9A+kXfIdC7EGa05PKeOTWb67AffHg9FDU5zAA6PTsXmnpgpMHuNdKcSDp8
	 BjLsBdF8ignmc3gHXwGFNaQ3mWuzQeKyRvHN5+cUXFLho1j1ht2vvNuahFN2ij4vmH+45
	 9R5yOLC8ghG3l5yJhe0XZApy1hYYChuvjQwwoiLebcrBlUGVGqrdN8eVBkzjcDGoDt+MV
	 IJEKc5wJiYtajn31J6Zt5BT+NrIi1Xw3QQBNrgOxUA08ajZy/tAooKqADsyr7+lm8yjwj
	 Ts1NSZaxqcA5gsH1R3ebpOy2rBjFlZemsxX26jZQiD7NAH5bXECUJ81RT/hC+TNVZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2368606A322
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2368606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ece5e9717so14410911cf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378440; x=1797983240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=cHV0N2xuveuadD84RYPYB1uJDURnUyNTydKnvil3tijSIycMgmu8cbcnInwZ/AGjPv
         luumSd16wv1f65ofKo2pZpNQHjQqUKhFf8k9BPgvjEOPN0tuLm7zeGcmFTy89YgSEwCK
         m14yPXdw/YRROBpth4uwx3NvQ3C4U99S2vx+4S7Lr+whwdpccAZK+58BmuvEqr4L6b9t
         Wg6MA2QOFPliIqE8VFKALziRG/+VYppKgro1emaq84q2XnDmsTBJR5+jBzXlO+uuTo5c
         YKsxSZ5Ikemh9kCH779SI/26O35ujCpKeqrXzmzjNUOi8vYEf0TwbOWaNYBdgOCEz9y+
         mSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378440; x=1797983240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=WAZhZDz16AjwPg10+KQzUiGgRB7Vqm8+9wX6JYY4+6NWjgAaNnDqb7dSAtsF60quAZ
         DmCBx5VniqGNwU5x4RVeSd9yy1wDyQNfKDBSnrtoNAfUMGagWUwVHs9KPSYXCgUXzmjG
         TFsGEtbht7jX5gvZacEWvd278UZ/2yMv/1xKHyi0IWu1hVPJpGIIJiYQcQDQg5LLclew
         1qWeG/1XdA0lunL8WlLB/EsDfQsPbRC5a4V022APdXckXvOfwgNdfcvgDebSzprQMTUJ
         XXo1gVTEalDp7kA4WbY20L4DvB4UHwf+BuhkHxrYGT74WDaYfv7GyAj3H9PkuPMa2HWw
         hurw==
X-Forwarded-Encrypted: i=1; AL+hErFVt5b7dHadAfsRvKaBGwQ2mmCJYTEYnw5evwKN23KICaF3STLBIv229BKxwN88IZVFh9+Um23Qp/u/Ng9I2akx@vger.kernel.org
X-Gm-Message-State: AB4q+uFZee1wG5ZNcDWBrUBHloPbA8ph2ru58VS4RyAse649fYtAyVp0
	n+GFAL+Qd8XTiVixXOfZDMOhUqdN6ksJp0ZiAEaqy7NBbZLLHG6d7gn7
X-Gm-Gg: AZFdTZckjdSqo2YzOAPfm+rW3zM6TSR/NAtnZYz0qIuxl9B/KzDXRxXLsIRNRY9wgRg
	yWK3RL6DM+YQE2++RedPHfu6HbY0MdWH/79iKdf8TLh7ERxArNzEfdFPZy6FQy5Zd59zi3OpG4N
	pcsDp0YlIMrw6jPt4QGuukwMsBwB8tA+07gPpaxVupeJIv4tleCkoFDxnxSrxYJiO+5V8PI3akc
	pXI806a4JKBwg1hvYP5YJdYLodKaLjqngxndyhvI4XB/EkT9MUQ7pzNOXAVCM5NMuqBchVC3i0t
	LEd9VIDGIZYPAOT5H2ZKkbidZ8/6Jsbu7xchp3O52QHF2MkE7vDfrp9ooA2axqLnHxYg+vgqrQB
	n3faEPGnV7j///tjEdQnukKtZsHAHBJkWNUOTbr0wcvoJFxZZNOVavqcIL9xxZHzqNsaAkvSzr4
	CjsjZyDUGTqTerV0ueg4unEjghrFAWg9TI47bZJJh+ql2BIHB27eoiXKJJEBkCP/EBwWhZ0XbVs
	hDJc4CzL06ZLQsjFMHxEzfIxqBP1uZvrcX5k8GzXvKxuW5HEZZDPTv+2yJjYrt1LRNrKP7hAAeA
	IyomLzA/LLEhJnIrqfFbrkPjEY9YaHckVc5+kUkYS70iQZFRNbdWfEo/+b6rmstygj4g2e/xnIs
	VPBt2evxBkbX/wmWix2UY7x2Bi0dQscRTm9d8qXx4Yy1ePzw=
X-Received: by 2002:a05:622a:a05:b0:535:a5f7:d598 with SMTP id d75a77b69052e-5603fe26f86mr5064781cf.39.1797378439666;
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm6250101cf.7.2026.12.15.15.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 02:47:16 +0300
Message-ID: <20261215234716.26-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215221652.95-1-ndokutovich@gmail.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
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

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Compare the page offset of ref_ctr_offset against the VMA page-offset
range instead of forming a byte address.  Shifting vma_start_pgoff() into
loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
mmap(), grown with mremap() and split with munmap() so that vm_pgoff
reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
ref_ctr_offset values and compare u64 page offsets, which avoids both the
32-bit truncation and the 64-bit overflow.

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Also tested on x86-64 with CONFIG_UPROBE_EVENTS=y: a private writable VMA
moved to pgoff 2^51 via mmap(), mremap() and munmap() is not matched and
enabling the event succeeds.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: Reject non-positive ref_ctr_offset values and compare page offsets in
    u64 instead of forming a byte address, avoiding the 64-bit shift
    overflow reported by Sashiko.

 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..ee544089842f 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
-
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	u64 ref_pgoff, pgoff;
+
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
-- 
2.43.0


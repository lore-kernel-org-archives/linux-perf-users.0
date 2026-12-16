Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393818;
	b=NwcRMyhb7jgK4QaGwe9IEdhgO6yN2POUm2HeHqVMbTxXPZG2sJ/jMWHcrBeauAVw8i+z
	 HnLHJMugL83fbPA472XlUPBELaEniSHF04Wc8A8LWgcdbyLffEwoc0DMata/ZUsNBGw+4
	 nw4kUifVrfgE3nMe2raHHddFd99avDbcMMYWBoiGlXJlmzsKItvEtS9tM6DwoY3pfpWGq
	 tQdsvGI9e8IZMQ9GXFujgosaNX1r5SMxGQdQKwFwUS3V5c6WIZnI5xhKHoMWzYavJkLra
	 YmTwLHjmy01IMGl3Wc+6yE4dy5dGCleaab4/3LMGGoPxJjYg2hwU1SbQ4v08yJDp34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
	b=pM8QmY997AFOPjlnRfBuUB795Zh8ZcmuLr/SaGg62TsS1MVQUDzc347C28sQq6e7oTiX
	 hMrdJxjVxzIjmu8bwuoidpi7ZigBaYXYWZd+ps32gS5f7ZMyAWWNA4DC+OASylu7MbQHX
	 HCz+RggaxCemNYHzG10eVncrm5EK+n0+MxanrOS3EfNIfD8yoGIp3z7MK91hQOcvJXp4y
	 5WI6JjA09unVtwDJSXJvykBCssTpmq8TQ01MNUei/unkfjhVCVEDXLWThZkXCvkzfjSu5
	 ybOXs/B9VGg6rIS7S6IVp4gHPQKunZz3i/FJyBu01eskwUq2axMdU4YGGwcZ94iruAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHqKA8wY;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74D9606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHqKA8wY
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso2811190eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393817; x=1797998617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
        b=ZHqKA8wYkBmK6y9yrwaS4GbuwsbATNkSlb4sN06M9XAscVXbRYnolch71WX+rnD79P
         eTWXFMtwFqqo7ju92b9ZJgNoeZuhKcpfrq1rN1AO3KiUuLVHpqqt5NW4CKwyRDc2wnc2
         umXTSPZ8rxz7JcGecUcMWJ8RbKXDOJDrMHJLo9775d0TlePQItVnOmc2gS2DqvUZCG8Y
         pc9UrPnB0y1KOSvhY8Qsdz8bB7VL3NGKi5s8qsbXp2ion78zO4LL+5JgI0od/RVyPapW
         DiSJfDBBWL8nWkezGkhtUNIYVrDD8a68xhamuQ7etMbRb5zZntsshCfxL85FiUcAslX1
         Hu0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393817; x=1797998617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6fYlXvY4dXqRCeFZ/6Y3fuJP6GKG3s30IywNfgjDXQ=;
        b=OEgHKNd8DjGsDoVlmeWOWz85nZKIjIt4LC8kZAxa9DAGocVydZbQTzey7mVB6OqjUj
         ARFFWY8jB5OBxjcz+8D9N4Yb0SCToPQEVq2QvQCaQ7xP+PJndhv/vBO1rog8lOQ6MVUi
         IrLf29fVxTzgf+DMFBQ1ARF/+rb+MKTTybjdoMB63SyDxnteUfJYMzPXqSt0uAUutfzs
         RoQayTr2CfCWYV8vLXGCvjzEc/FxQc1CxqQXhcETD8YeTjW001WULuuiYkI4xUUJU9mR
         7DA+WvMad7eOKtWqMdGrW+V72W4qgpjuxLp1mRosg5bsTFdhcFDhIwo3yJmOi5bjiDfw
         tzwg==
X-Forwarded-Encrypted: i=1; AL+hErHr8CYeUFSnSx3IhCpi0mRPDVhtM8e60CK4qGZKwuLi3hYMH0PqLlNfOdmX2MPti4MC1Rn3xd54tIhRsXEY0j6k@vger.kernel.org
X-Gm-Message-State: AB4q+uGhIMX6odlfhCadoWQpoZpEHsLyQo2X2IpEVoD/Q6WfikBy8SxY
	ecu+cBXhym/1qKp96ehqUeCTI8j9WGgh7GgelINtKxUels2F3Zw+vA+f
X-Gm-Gg: AZFdTZd/c2JYaYvvSlxzp0zVznXq4Cs3SKHUgh2joDeX9625qRfQbCV8681MMjg0uAT
	ZnAABFQlxZr+31fuuCZWdd8yX+SsadBsL9j8kA/chJUiSv8n9HsWZ0O4tGvO0SYUGhoZhhWCZW/
	4sFT9OuLf8Ro7r8nZKazZ3M686GQY4SxrLe3PSz3Bha800QSwQy4ga9l6pusW1WvKOr5iXsxsrf
	ZFMcAFS3xWp9z5RvLKOAk+5qstdXeev33TAokNN2YNQC+mbxx9vNFKW/lJ0WC5Q93CSKkiZRjOX
	3F9I6cmW1B5Ga8gd4ehwj+UHdadAStRuD5DSn2TXxjdr3BY1dI9YrrNtHnJTSXSTVEUb58TrRAv
	KVKDvzRNDI2/Wqn5poZhX61E2n3hLmj1+P6i2SEESzo9CeHTY1OuSVz17WBFEdAAj5nv65/gb7z
	Jrrg8M20q/AtDCIEpqHNOPPxJD9GYokjFw9Eq/oJUPx/D27F8DLHGtb0b07Zv1//Wui4jzyqtj6
	mV6Bie9RGoCYh70T1mmntG5cGD1SDrbzY48NLotDv0rQHxdhrrAHwfokZXAYAumvK1KHOFdBEH1
	RoU3Elq1FI2OKS+IHdToJGrPuoBu5tGKBP256vWOe/DrFpFYu/mmtvW8SKJJQlGhzhU/5WJJNUK
	D0UY=
X-Received: by 2002:a05:7300:640a:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a540bd02cmr2136377eec.11.1797393816769;
        Tue, 15 Dec 2026 20:03:36 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:36 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v4 0/3] perf/core: Fix code page size leaks and espfix hang
Date: Wed, 16 Dec 2026 13:03:29 +0900
Message-ID: <20261216040332.7195-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patches 1 and 2 close two ways to learn kernel page sizes through
PERF_SAMPLE_CODE_PAGE_SIZE, which on x86 breaks KASLR: a kernel address
as the IP of a user mode sample (patch 1), and a guest IP that is looked
up in the host page tables (patch 2). Patch 3 fixes the endless page
table walk on a bad pmd (espfix). Without patch 1 an unprivileged user
can trigger it; with patch 1, events allowed to profile the kernel
still can.

v3: https://lore.kernel.org/all/20261214043722.109440-1-ljyoung04@gmail.com/
v2: https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/
v1: https://lore.kernel.org/all/20261202063433.279947-1-ljyoung04@gmail.com/

Changes in v4:
- Patch 1 no longer touches guest samples. v3 compared guest IPs with
  the host TASK_SIZE_MAX. That hid valid guest IPs and still left the
  other guest IPs to be looked up in the host page tables. The new
  patch 2 reports a code page size of 0 for guest samples instead and
  leaves the guest IP alone (Sashiko AI review).
- Patch 1 reads the IP only after the exclude_kernel and user mode
  checks again (Sashiko AI review).
- Patch 1 keeps IPs in the gate area (x86-64 vsyscall page, ARM kuser
  helpers page) (Sashiko AI review).
- Patch 3 checks for a bad entry at every level of the walk (Peter). The
  checks come after the leaf check of each level, see the notes in the
  patch. It also returns 0 when pte_offset_map() fails instead of trying
  again (Sashiko AI review).
- Rebased on v7.4-rc7.

Changes in v3:
- Patch 1 also filtered guest IPs (Sashiko AI review of v2).

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer(), where data->ip is
  set, instead of in perf_get_page_size() (Peter).
- Split the bad pmd fix into its own patch (Peter).
- Shorter changelogs.

The problems in patches 1 and 3 were found with an AI coding assistant
(Claude), the one in patch 2 by the Sashiko AI review of v2. Claude also
drafted the patches and changelogs. The tests listed in each patch were
run on the kernels described there.

JunYoung Lee (3):
  perf/core: Don't report a kernel IP for exclude_kernel events
  perf/core: Don't look up a guest IP in the host page tables
  perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

 kernel/events/core.c | 44 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 5 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

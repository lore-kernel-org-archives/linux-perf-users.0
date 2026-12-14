Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246987;
	b=2sXnUZqTGobGX/NXLLC3kfZModfq8ejdo5cR3x2zpFZSIRuVJ4Ll6S1ZhsmYa7BZQmXw
	 gbW8iJ5KACOE0ywKwaIYyo2AI0giQHlbMNbzm4WX+2yWLI8A+LhXED1U60dnhL9J64S/R
	 jVROEBYGUGfod7W7OQ8CXYw5lSLq1VGZKfTq4Lr6YhIiNALB1RnTdgnPP7h9q4Rwg8g3C
	 cw898hkwyWVZrzhjpEVv4W44JbbuWKlf8N+4rjY8joPh9hvKvc+OcSdau7ru7tjBshZGr
	 ji1fy9iieBKOiNDRwfsyTcIYC42AHzg0kmNczTpSPiLDfmTc1PoOxeUQklcZDhoC63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
	b=on2pnxVsTSZn44AwSyxnN8Ed2fYOsZ9YVz6sRdaeGuyLc3izVeLpij3P829WURiM+irm
	 uqhNBGPN9Iw5nlVnayjTvetSOwl4Q4sEu/2kx9RuokWl501EO4rplqHwYklJDX7EgKZNN
	 uWINXp92y4pc6qY0lW6dii/+ycxHM4S7JCZ/BCMpPLW0XXf3o+Qjfu1f+8cLTVKrMTKiO
	 jtiCMf7BL8DW4zPTHBl0ozrtVngiXcOzaLEyjUUyD9JXKflz3ndZb/fofqYseOK3RNbJR
	 ZD2Ixs16Sgf77DqHGYzZU5SphrPp1CXY7Z2/2+7hhm4CDhM7/gYv+tzKNGmyC/tF6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T6/CQ9Fn";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6D1606A691
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6D1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6/CQ9Fn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so4245691eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 03:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246986; x=1797851786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
        b=T6/CQ9FnbRthyjKOmy4ovBog0YmqvxWIj+xHJNQWLMMmGYuCYIj741/0IdFdzJQzZL
         b/6+pXEEkDs9PiHzsZt2eNkt1HK2MC6HErFwaLXfu2If4kf1H8ubP7ZLrUL7GWk207NM
         g2o2KIv6RnvhkdJFGz8CgzJFVjEngaaPVCOsI0z8fk51JkBRCoyrnD3o0F9RtTknhBxl
         FxilppueHNjdmJKyqqq/JHGUnftymBPpKUlOcEDjCAmZTMZdbMUFCalWpTM3gfCPWvwz
         pnANo0BgJG03LgK01JAnkNQoc85DPpaxsa+us4ES9YJJtWSPoEpWlqmCT8bn5Jo7k8Bj
         gt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246986; x=1797851786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozK5H2nvCcodCqi3ofiPe02U+B8WH3/Fj3h6+84kNfU=;
        b=ZpeBsOJk9wBL8fM0ToUtOX9MJJAHa9SIP6QX2CnAnoE/lcDvSOIbplM+MwpSlY9Lmz
         gqXwNkc4YYoZQprzkSQfmQY9yAlja9/E3wYW0CyAFjTacazbjhjkU4Ta1Lf4T6ErXYx3
         qeD20r/qeeIhVv+i6aFM2KcQA8f1Ex8ndrCkJxJFytFPJ9K3O3jS26Lvq6SljCipq86t
         1U+e+UOw3aJ5fsg0g6xs5VjRleRZ0o7am2vc+bbMLuGahxyaP4WOBdXxNLFkbffbTJDA
         3RmKKQa9cMfPi2D1a5gaJbAQuqDpKzbzMAXhQVocavmk8O/4B0hrjU1xBTUGmDsWSe47
         cnYw==
X-Forwarded-Encrypted: i=1; AL+hErFAsRxpA4SRGLEsvDC7G724wcR0kPTRJwxkolZM6dRQFgGJGPLx60OCXfX4AOUHW+XCssUI2DuFsvVR/RKDUWoI@vger.kernel.org
X-Gm-Message-State: AB4q+uFAaWX8noO6o4tgTup3/KlREmdmGSJ3KtJXCNX2092MxGXHtXIZ
	53W4B07kf4v5B/2/c3Clf1kTmjn39zqDlzdc4RDGvg6zCrbNaoa++/+P
X-Gm-Gg: AZFdTZeJZWiADwdbUDFO0c4c5nZdeJEz429WYe08G4MPe6rJsiphddnDYEz/xcczlRd
	6XTbYEMfu40syHTvDjYKsvda4UZKU3ozfnqreEAfzd/pzb4UpdjtUMrmDl9hmU7MbJUIE8MYXJR
	3RIBWCE8pfbDSP2RCaWc2Z2BC0lvHqyFFcgusSBealTCK0xlVG5JhUZLlIik8Jr/Mqutc325v5O
	3g0affMVIecQmoDvZ74HjbbS0IHhpLoQdRchK+nmhYteU1O1sB8j1cFDwPZWCLWtKWuTisv4HGB
	3resj2nmBhxA9W5cRwhmDsL/lb6OtTyk4Ik5ts7r3Um7PzbUFVsjf3iA0HLBp9/ho8H6vmr+VOP
	3fC4BM2vA3Dan44MvUHobpUo7nRPh2xXLbpjNYC7jrepStb4kx2lviWRlPZZgmopDHWid5jHNci
	RzXcwmvwRJ9M7GOjkLwRm+h5CkeIp6UN/1l3IApZLH5Pr7payRJt6zvAwS50zSH3hAmcTQ2+BL6
	aR4M7NXAc2OaRWWfC709EvKQ7phWYpxnAe00Re3/Vhxn3R5GnMEdQ6qHKz0+hiTYIqL6bepCx7h
	/D6oB03uvQqzI8CnUAflYcBpJyYQ54/AsHJDXJUDFc9gE2eChbIJcv7Gsf3H+w906+gCxMxM1Tg
	Dpg==
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr9187617eec.36.1797246985983;
        Mon, 14 Dec 2026 03:16:25 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm41833048eec.6.2026.12.14.03.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:16:25 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	david@kernel.org,
	irogers@google.com,
	james.clark@linaro.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	ljyoung04@gmail.com,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	peterx@redhat.com
Subject: Re: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Mon, 14 Dec 2026 20:16:20 +0900
Message-ID: <20261214111620.762626-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214102208.GL2668804@noisy.programming.kicks-ass.net>
References: <20261214102208.GL2668804@noisy.programming.kicks-ass.net>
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

On Mon, Dec 14, 2026, Peter Zijlstra wrote:
> Does it make sense to generalize and write it like so?

Yes, checking every level makes sense. v4 will do that.

One change against your diff: the bad checks have to come after the
leaf checks. A leaf entry also counts as bad on several architectures:
x86 (pmd_bad() and pud_bad() reject _PAGE_PSE), arm64 (!pmd_table()),
riscv (_PAGE_LEAF) and 32-bit ARM (pmd_bad() is pmd_leaf() on 2-level,
!PMD_TABLE_BIT on LPAE).

With the checks in front of the leaf checks, as in your diff, every 2M
and 1G mapping reports a page size of 0. I tried both orders on x86-64
(v7.4-rc7, root, exclude_kernel=0):

                          bad first    bad after leaf
  kernel text (2M)        0            2M
  direct map (2M)         0            2M
  direct map (1G)         0            1G
  vmemmap (2M)            0            2M
  vmalloc (4K)            4K           4K
  espfix                  0            0

espfix is 0 either way because its PUD/PMD entries are built with
(_KERNPG_TABLE & ~_PAGE_RW) | _PAGE_NX, so pud_bad()/pmd_bad() are
true for them. Without any bad check, that pmd makes pte_offset_map()
return NULL and the walk spins on "goto again".

So v4 has, at each level:

        if (pmd_leaf(pmd))
                return pmd_leaf_size(pmd);

        if (pmd_bad(pmd))
                return 0;

pte_offset_map() is given the local copy of pmd, so once that copy has
passed the present, leaf and bad checks it cannot fail, and the
"goto again" retry is dead. v4 drops the retry and turns the NULL
check into a plain "return 0".

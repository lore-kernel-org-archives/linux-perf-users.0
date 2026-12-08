Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728845;
	b=K+BLWWpnzd3Sk4H54eO1j+BJzRBSHctym9s//rRrJdPGQ4/joeX3e9y9UwS+hNGQsy33
	 tI/5kdsAsK6ZOtbK21EwMlxPtxvG8mmCIcyupdaSIeIMBCAhelmHnXSg1maaTzTHvUv8K
	 35a47lCLROYFW5bP5Kf0jj/DQKZ/qSG2tbdS4T6E2ZhI8Dh/+720Z4vm9Q6Mt4cgs58ny
	 bNOImgn87DipauvyWNLv+u2TVwtZaNpnN5U+IciHCKXpq85yqqsAO1AbLHw/MMkf0LcxN
	 PU9VMH4AjkFxr6R9eo92T8mo+y4lSo6yW0Yzpa6hLnqAxXh1Ebw7n5IaJWbzABk43yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728845;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Mime-Version:In-Reply-To:
	 References:To:Cc:Subject:Content-Transfer-Encoding:Content-Type:From:
	 X-Original-From:X-Mailer:Date:X-Lms-Return-Path;
	bh=nTLvJyKgsvVUimBK+97RHi7K9KTlhF+R97cQ7x4SlRA=;
	b=y+un3yDGLSx+o9ZC2+nxv817eTMFCoh6ofsxXZYkLoSZm7/LLfjHTorEQwIDyMtbX55X
	 Sr2mr8lGr/CU7WG7AW2c3n7t7dmtgLKswUdPRmyDJr16qS0ngnWyVJkbcmajRX80lh2vv
	 C98LmZn8fWuADBOPd5B2yryxe3oVad4Lc0sjtMryUflssaitJl+sukSoq12Q/KYZTYynK
	 kK3aGfJ8AgShrXU+qGTDDLecC/P+y08gp4mE409QVrLXfweibCnhOuTD+vksqmVhJMeVt
	 2jSiDFW+wFJr/UY9WYFEftgt17lokwi/5tSr8ex8hzHFIl3H0R1TnvsEWRy+3kOV4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=McWRNiBY;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DFA606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 11:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=McWRNiBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796728839; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=nTLvJyKgsvVUimBK+97RHi7K9KTlhF+R97cQ7x4SlRA=;
 b=McWRNiBYPUrN+SF5Oz0s85DVmbHDFMnluuxHsu3b9gPftcxKk6fzDtzAz30cxikvxJwRmT
 TffPPzk/WaDOsj4V5UvOeD4MIFYE1i+y3S/3TJ3TSVvYjVUtg8NhwSlJ85Pzl+bRbw851/
 Lz16ng6lt0a0bPDFm3WqqTkkc42MrB82C4nYANekOvvsIQtco3y2NepfAS75YdyJrQmWq5
 GBA2XDAgEwJNht1/QswQVsb2dfq16QzxlbQgV4iz+3D1jb9gijnq7xzS3MRVRiAVBIP/kr
 WvxcwsYNh69iNyHAG5EnHLT59Ff3hMOh5Ll4j9VI0mraxpkFK9XaxmIp7a9fZg==
Message-Id: <20261208112014.84684-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <179139291278.1120510.13167877618594247003@gmail.com>
References: <179139291278.1120510.13167877618594247003@gmail.com>
To: "vineash" <vineash30640@gmail.com>
Cc: <peterz@infradead.org>, <mingo@redhat.com>, <acme@kernel.org>, 
	<namhyung@kernel.org>, <kan.liang@linux.intel.com>, 
	<mark.rutland@arm.com>, <alexander.shishkin@linux.intel.com>, 
	<jolsa@kernel.org>, <irogers@google.com>, <adrian.hunter@intel.com>, 
	<james.clark@linaro.org>, <linux-perf-users@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide perf_ctx_data reference
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Date: Tue,  8 Dec 2026 19:20:14 +0800
X-Lms-Return-Path: <lba+26b17e805+2b5b4f+vger.kernel.org+zhaogongyi@bytedance.com>

Hi Vineash,

I tested the code changes in this v2 patch on an x86_64 QEMU/KVM guest
with 8 vCPUs and 6 GiB of memory, using a syzkaller C reproducer for
the refcount underflow in detach_task_ctx_data(). The guest was booted
with panic_on_warn=0.

  Baseline:  Linux v7.4-rc6, commit 292ac9b693fa. The reproducer
             triggered "refcount_t: underflow; use-after-free" in
             detach_task_ctx_data() after 35.65 seconds.

  Patched:   The same baseline with the v2 code changes applied. The
             reproducer ran for 600 seconds without the target
             refcount underflow warning.

This was one baseline run and one patched run. The result supports the
fix for the observed underflow; it does not measure the race's hit rate
or cover every perf_ctx_data attach path.

Tested-by: Zhao Gongyi <zhaogongyi@bytedance.com>

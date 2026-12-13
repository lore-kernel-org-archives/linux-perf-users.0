Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196375;
	b=qjcdVF0HlHbUlX1RUwKJ0lJI653bS4JknWzSc49FRAjb5KJD1NPJoXjTTBtSUeNv28G7
	 N/q4XEsQieIwyI7KHcH39tSNA8fzj3OtRIFByZ9J+H42Re3UNhUVNH+QY142ZcYxuZS8T
	 NysxT7y0RFR5GoCh0xvdPqZzrrz8871hM0R2bzGT1g4L1UPM2ahHGqTY+ZREM+sva7O1Q
	 XD2NtCy6q+AtjOxwdkpz4JHKZSXQr2hFNsJ9LsejY5qbR9tO0RJAHlPlvqRZQ/7mwgt1O
	 CZDUWn1hbO1Y7zyrwhT/5rKsDM6YZBBvOdc9Txz1KvN2XvL65wRkB7368x75LZn3RnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196375;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=TTUe2QqLJvVAzwAL+ZRXPnWKYi0FUlfWIYZ60Sc7EuY=;
	b=jDlzDQOdi0UAqiGGGGdKIcrLImDvThB8b2QuV8APR4cgruO316OyY6BpCeuzNseCyU2e
	 9VDEGvRJZel+ZY/7N7g6a74zQ5z5bXKfg+y9HrijKfFAf816D3gk/GDaWqG+C8wdPH77N
	 n1FyIQiZKOr48aSy2dyN7yoGTBTMJw1aBAGYlgodVgbTeZKVzrOnWBRXfpssiWptGUrNB
	 nFYTsL/MLbtT66ZjEEGrv/e+woIqEqet0+b3q3pOvzfwOh/RbxJfG2m/zGkTPPv1/xRVw
	 bGd7GCX9Tt1KUtviYALYCbsK1wwVqZblDQ7cBA4YatpHeXp4w7FZlMqS1ORM/YNMK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="I/9XLx9T";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7383F606A31D;
	Sun, 13 Dec 2026 21:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7383F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=I/9XLx9T
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jnbcX30tlzMkyq;
	Sun, 13 Dec 2026 22:12:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797196364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTUe2QqLJvVAzwAL+ZRXPnWKYi0FUlfWIYZ60Sc7EuY=;
	b=I/9XLx9TDBjGdXpks7mMi1XAk/PBj4KepF3mvKt3C729FEE1gEL4ML9EgJUOnG4ZMihHVt
	+XE84hDDLzzRaNoMo0q4CwyL5xMIi3TP5L1O2X1ke4hzDFCJ2Lb3HuE47Ckrf05R56p2zC
	IMpiSNpecgLLqyjJrRmF5DZAVxu5cPeUzJibw3HBZ3HUMmJTFc1QYMnd5puD+ouQ8ZwWiE
	zcu73rNHilRl+zPCEAJ/mXZhSx2EFb69pUrMLc5Q77KxXVH8x6ZETmOB0p8SvX8R7Xrwa0
	lWm2vmCCUQbtCMDL0MMeGanXfp7hkr7lhiO38YzcV+DVB8FS6xfVfsmqt4UoUA==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: Re: [PATCH v6 0/5] perf/core: Throttle a group outside the PMU interrupt handler
Date: Sun, 13 Dec 2026 23:12:41 +0200
Message-ID: <20261213211241.67712-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208231707.58243-1-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: guudognmx4rosgh6osgts1eq9jyf1sys
X-MBO-RS-ID: e7038625cc1969f099b

On Wed, 9 Dec 2026 01:17:02 +0200, Oancea Catalin wrote:
> Patch 5 is for the event which patch 2 stops at once. Stopped ahead
> of its group, it counts less than its siblings, which is again what
> Dapeng objected to. With a kernel cycles leader at a period of 2000
> and one sample per tick, a counting cycles sibling counted 26.2
> million in 10 seconds in the guest below and its leader 19.5 million.

I will drop patch 5 in v7. It relies on the PMU restarting an event
from inside its own overflow handler, and the review [1] questions
that for the AMD handler without PerfMonV2 and for P6. So an event
which overflows a second time before the irq_work has run will be
stopped ahead of its group again, until the irq_work stops the rest.

v7 will also address the points raised on patch 2 [2].

[1] https://lore.kernel.org/all/sashiko-outbox-257676@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-257684@kernel.org/

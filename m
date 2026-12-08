Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765800;
	b=Xm773c0OPHihlofz09XFdQVFIn8/pFB0spHHWVZN5ebaZmqcW1Og2SmBOl/zLjw6J9hu
	 YGopyAzTErMVgzPj/Kq/Jru2Y+yrxu8EKuGO52Kd98uIhHrkU+05W4IkWrr28SuBPgN5T
	 zIKklRvcqi5SrZ9tQ64beQ0mKpZVpzdbwg3I124k3vv98mEc/Z8R1yRIoyBvP/iE39MaQ
	 70XML8/ZCbIIZlgPIeqGyr9mIoIlRw1g0G2oeW/KeUvA8iIVVL7f3+Mdqxl/Hh6ID/idK
	 3o2D/qGv1tVa78FGlARt1D+/Qh8s8bhTWLXmXvxug09rMyvuvhAak+SOvO+AwBsln/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
	b=UghCViwyHw5eqb3rVSy1oF38faQwtaPHUxLCPI9Bdyib70FmSRR3utPbgYbsZfkgMfPm
	 SQuCZW0Jm3ZROqLqLsk9/xdsEPapxDyXwfY6d6j9jwGc9wwGP/vxY+tDno9V5VgFBOSUx
	 rM1cmBQXfu3pXP9075wiQVrkea8u9Pd1iHJdpgleU6XXiFvY07wsyr40j4ajDhmcKquDg
	 xYTRawlVBJOnS5UZtYe4wrGrVP1PKmtNS6dkuciuaAqxCfAp1XohYb9gRIWmB7uk5qIGl
	 HvzfddTqt5OiHu9zYpMxbmpZ4TBCeCxRVDUAJk2BfrNg8D92mDW/vSLOVucZE3xnLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgh2Qtvp;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942C1606A33F
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942C1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgh2Qtvp
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so590139c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765800; x=1797370600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
        b=Zgh2QtvpLgfaY0AN/U03dAa+8WJpLeRl7tYC+dEjI+PcW+a5nGVYZUTkpC606IU25F
         F2Fw0fgonKuXyAWkFN24hmeEdK5S5JBuYSdnW656wf1kabmb3yDYyJZsRYNRYNiBJNwj
         yF/BV8BzwpQLZtRDxssahAIEG8dyeKfPSNAo3fRA7uc05WJ5aHYAaGEe9gsln7iRS2Vy
         7VG1KBJAUPi8r7DeoLQRTWYhgQCk05v7xp5l3fU+OkKvBioNxMRG+seTZim/zf5WeQHO
         0tQfvjdUWwkcgKEmZykSjniPq5D7TpJ/yuktE9c+ug1jiRppt5+f0MyIlMAYjV3yJJRy
         tOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765800; x=1797370600;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
        b=JFt/2e5yV2Kzs53mzr7ziDEBzgT2UC72UUVQtynJGDelIIvCUNKvMmxk+zdm6mDbGQ
         81Ku1CmzFkslhxVEwiVmvRSJIgjRq3O44oMU4ZwmPXmZRI3/afUtvwjKj7pOAjeRrLEx
         bIMKNsnssao5aFT/XCBqLn+1blX40V7xej1L+LjzMVYY62gE3RAgp7piFWGXu3FZMGV+
         bpio+Q1ni0L0rRvXf+JspX/MWdUlkbqE9mKdr5E0FF2huGT38TKW73fm2+NW9uu5gFif
         syNvmsiYLMgmApeHubrlQAWlLOOFwpv5N3CW7R0Y85oVkOH0TX/nIfNe1Y7yPAtNxqk8
         RQNQ==
X-Forwarded-Encrypted: i=1; AL+hErHt/3/8YZVsfC/k1YBUHqWoMbNBx0bw3fzCqVqBJnaSp7Vr/DF68Y3kTEkWOepk18FiCBUXSeyrJpgvckFj+pBo@vger.kernel.org
X-Gm-Message-State: APuU4Z8PZz9RKMU2KwEUCoveoOYRfKs0WZpGz/4CZkMu5/Xw61g1Xc+j
	cGGjIWtaN/REKND8++sL+LljrykCq1bLdPldOQNNqXubYVSCKE8GLq3b7KiwLFsnp+Li09hguG1
	1UxmmX7Yp1Q==
X-Received: from dlgn23-n1.prod.google.com ([2002:a05:7022:b197:10b0:1ac:91b6:8ddc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:205c:20b0:1b5:b713:5863
 with SMTP id a92af1059eb24-1b5fe84d2acmr409561c88.20.1796765799508; Tue, 08
 Dec 2026 13:36:39 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:27 -0800
In-Reply-To: <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-3-irogers@google.com>
 <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-2-irogers@google.com>
Subject: Re: [PATCH v12 02/12] perf callchain: Use deterministic DSO
 comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026 at 7:24 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks, this also makes the eager vs lazy --children comparison in
> lazy_load_symbols.sh deterministic. I haven't seen it fail there, but
> it could have.
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks! Picked up your Reviewed-by for v13.

Thanks,
Ian

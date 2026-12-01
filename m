Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084215;
	b=SWep5uKt+rPCATUHS/g/WauwMCKPZslxIuobExmW7DE4oGsx37zTInJvp6oSeVDXmTmR
	 Tn++aP7ebUd3jlNYil3g4/kFRIlO2qPgYCfyw/OegCr0j469+2o8zOLP4jiABnPKZwINj
	 2lcS7x0/p5JwkW1yx9zRCUcLcnkOONyzhTjDrR0/khGTJqTUlmDCXfKSfCvf19MrcYZfY
	 UgKKQdX6a7jirp2IbHClaTMsM+TCTMaRSOjI5SlaqatycZNP9HI/3tzUoO1eXxsNmQtx+
	 Q84BfSOlHuAYRSHllN6K9zEBrn2dGck90XuFB+VRogFngS5rrvStcj8OA9lRRco+/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
	b=HuHnhVsoGdjwqrkXYuY4JQYzEttjZIJPRJKrC82po7ljfABAHVHOjVT1JREeZqh8pChk
	 CToU2Ey201iQb3z5qCExk8AScyxuuXv4cffaVCrQLqbkx5lvzR6f3tgAY88d4QmThU9YM
	 qNVzMg78TrgHb+atsUru7MQD//Ue3NnkXEqs0SmfGajh25RgUdWuzqqPv/XhJAdDCxY9y
	 QrA2mEChuo30jCkxgMIdThz8oYoHpKzoB9RTIrrklJ32oAJ6Ds+NWOxR/mlC42JC61bos
	 WSCVc7SlQqufZ0Vpzesr9TYl12mwj+TiIv3OUEkHnjrdJ5x97Ivm4vNW9chvHrmPnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26337606A320
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 00:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26337606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwl26BjU
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b597558c4cso11688805b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084213; x=1796689013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=kwl26BjUqzm2qEZWToCplWQqsvhIz3XPXatofzxkS3+LvMw8r4w7LEhSGx77QmpZBb
         sSqLBXeHJqEFVIvhy0kyMM9z/3u5OhSViimPcobtBItzwdlW4aC2who1pAlpZF/Wqt9V
         LjUrJiu/ZMmoScASUg5f9v31UIU2xypsiYWwfBAQuen9A8wRFTKpV67cpYmcow0izulA
         vzp07Ht6furJBrwumGLdA/uTYfcqOkv0eCvG8VNCCAVSFDMEC7SxKpgvuMj32+N9t0LD
         ABL8plcrLi6/15EjgLSXdBa13zseTWQXDKI4whM7hAep3q4HiQ7tC19ona0A6/wH5Fqw
         4tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084213; x=1796689013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=mhuUiWONQwCnBIDakp8FWxCtRgrDkFwvae5F21L18kOK994Xq1I/F6O28TXcO7hEJ5
         O6DMWphv12TWZ/81mtFQmOFMpFEDXhizyS5eExTxMj8CiST+tLWwilnWVgiv11aFnQ72
         fAKBybKDdl5kjfFbRcc2ef0KHSFZYCSM9JM+/SPu+p6K4cBamrMReLGB3oj0vCvFfPcD
         jfPaQ71HD7rm6YSRUdoLTsxYthYHZh13Dud0v8x/YOS0HXJy4UrSQKGTK6mktSRK7yE5
         4KiQbJGrk8qx5b/0NNA4mpoxMuB/fxhRCUGS9aXTlLtiQCQgbOJDQcp6vsnAqWJXBVLp
         QHeA==
X-Forwarded-Encrypted: i=1; AL+hErHkr1OUbQ6yxxPb3CFVAGdQ1Up3eLQi013iJhz4P2XNCfsYGtYF/XovLvEbcA6eVqlgjV2Fo3BYaYpTNYdieWMF@vger.kernel.org
X-Gm-Message-State: APuU4Z+34HFlBXcX2JaB+gsuX5KPYoNqA7zc2U352GVTkRjz7KYnSokY
	2wK39XTqwTThKZgvJ1hVS0ecy25Kp7slBmToEq8ok5Cn6P179br4GEk6fSnYza3TOrE59BQEm8w
	3HNoa1JuyVigvgD/OSZit9Io0cw==
X-Received: from iocow4-n2.prod.google.com ([2002:a05:6602:c5c4:20b0:9c4:bd6e:a838])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id 5614622812f47-57a0a404fcfmr36448512b6e.21.1796084212742;
 Mon, 30 Nov 2026 16:16:52 -0800 (PST)
Date: Tue,  1 Dec 2026 00:16:01 +0000
In-Reply-To: <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com> <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201001651.930488-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 00/33] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

James Clark <james.clark@linaro.org> writes:

> Tested-by: James Clark <james.clark@linaro.org>
>
> Re-tested some of the old bugs and ran the Perf tests on a partitioned
> guest on Orion O6 and N1SDP boards. Also tested some basic Perf commands
> in a nested guest using your QEMU patches on the FVP.
>
> Had a quick scan through the patches and LGTM. I'm impressed you managed
> to get the sashiko comments down to just one for such a big patchset.

Thanks for the testing and the compliment James!

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046836;
	b=KrNohNANuZYNZh+sacQH5ejpUoLKaSFMJBWjdfGfuXosgkdEHD88+4JXj8aG0DUzgghv
	 06Qn+wReBC2Aj16XoLx9iehOUcz57BFSTSMm94G3u6dRVSyXtCqmiWWZE2m2uhdaO2vi/
	 gGNMoEoxVFQvwX039C3V9DP8IvxM9sinKkJ0UBluMd2qZ9wDLNWG1leqjszil15Q53HyN
	 oM5O3zuIqVA7q1qf7NnllMHBsbEmzTC2cfsPqp6exFUJGD8v01YOEmXKGoG8hm+iGek8G
	 3pK/TWKqFNkk5n6BF2PT7tnPx3Oz92dH3W+rknDptQmPpxv5iMcRTM/iqfnsbDMKHZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046836;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=PRl/skgzD4nj7L584Xlk14yXuwe9wa5XCZ7nRICclzA=;
	b=KasQOsQyto0aPHJBd+Oqpv1elGy+mnJgg0bF5ZyP3hWITo0IsbrtorGjiTI5PTWYTtwG
	 uPx/4TJU6bdnBtcUAfua/6zKy8vNAMmiUnpnMp5HPLb3/PcmcbbCjxRB3MdzVMwIHto+K
	 Dww4hFQgOns72UEUhbiE5eLzZxuVxotVaJPer5Dezv/0tfe/U4sb2LQ37zpaMy1v92aTW
	 chE88f6N3QNRzkOQUuhrF/TVZQcx7+5qs9hQlDA1kVKk8Mtl/UQVruik+zALAYAuFdz1J
	 uwDbBWwD9ClaJbKhIqXSZLg9W0riH73tWxZo4qNNmZ+bIWgGlDFv3UPAFJvjEmRQGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noxgUE3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4EF606A31A;
	Sat, 12 Dec 2026 03:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noxgUE3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BA61F00936;
	Sat, 12 Dec 2026 03:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046835;
	bh=PRl/skgzD4nj7L584Xlk14yXuwe9wa5XCZ7nRICclzA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=noxgUE3gxv3XcTvWCMwTkoEdGY/8SA/9Qtvq5+hl4tYGnIwbNBH/1QNpid28YhDkc
	 KW/Cuf8h75EeBJTrhPNB5c1KoKL2cmGo+q7sOIDXZgnHXDlAgmE9bz/KPK1v7XVnPU
	 +h2u3YAtZL7wvifdhwymT0ObgHknHNKcGycG+ZbT77yebIioi9XlY90pHbmKkzDBfA
	 2Gcv7ym6SSbIgihZU/i44Cpk5sw+m8Ooo+JYVZmSoPBXEGXmj/IijHph++Fl4h/tmt
	 AdGMyes/ebhQXzcwPDJiHmw17J+tvM1YamgA9b/dV+8BnlU0Pc+dnScLr4Co0jQnvu
	 vGaYs42Cnv5BQ==
Date: Fri, 11 Dec 2026 20:40:29 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: patchwork-bot+linux-riscv@kernel.org, pjw@kernel.org, 
    linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
    anup@brainfault.org, irogers@google.com, robh@kernel.org, 
    mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
    james.clark@linaro.org, namhyung@kernel.org, 
    linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
    linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
    devicetree@vger.kernel.org
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
In-Reply-To: <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
Message-ID: <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org> <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hi Atish,

On Fri, 11 Dec 2026, Atish Patra wrote:

> Hi Paul,
> I have sent a v10 based on riscv/for-next that you can apply directly after
> dropping the existing patches.
> If it is too much hassle, please let me know. I can send the fix commits for
> appropriate original commits that
> you can squash as well. Please let me know whatever you prefer.
> 
> Thanks for rebase and queuing the patches!

Thank you for updating the series so quickly.  I went ahead and replaced 
the rebased v9 with your v10 in riscv/for-next.


- Paul

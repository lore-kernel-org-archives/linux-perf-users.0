Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193027;
	b=nvBKssE2cAlBzBEAPHG39i8lX9EAXiWzhT7m4sI070UVrg5MZUyeg1rAbECzhxb67Dmw
	 FpfjHztQGezuaggRLA8RvgAl30LkhuJQI/TGXBy4Ao/ZWbuyJxmQWyaU2stzD67AKHgG5
	 xp6X9PxGLVS8UP1ftPEQcv4IquzU/rbBJuD7MqABYp8xA9DqfghXiyPI48rx9pmLiltSz
	 pwA1Hw5Cu1Rjaj9D46xnC++j6xRoYYH81ENANHOMA0vIIxDH3usMI5crTljHeKZrJWVqD
	 Q8KTziMJp/N4Lkah/6lAdhvE3jpXFWmU7vmFCvzgG+iNiQEGQSLM0wPGyzBr22OErHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193027;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ocjKXPQtFSOGkIG+eUuqYa5geH+0DskB+k5jjseJcfA=;
	b=FthbKPVdaaSA7roO2i+CJYPsOdo3pnELpccpR29TG8IMOTbXQOddcJSkZ5/2ZZJqLssd
	 6rUZKmQlXrqhQ5jsb8fIYNNIPDrZpa1uzGLDFpQCtn8/bEW2ddmjmCZIXW8NqnJNHpWUJ
	 ZvDKDv9EiNuXMWbK5LEl/ANEnOX5vQ5ZQal56PoJnrpdvdUrPjujgjaRQlxhV+XTyTumB
	 ohkLUIAqw0UUzfInQFEB4XrjTIsmGPjyuzIbKAgfEmREYKQbcFgl4DhdA3FHhy2LtjfDf
	 Gk+at9pMfAbxzTxojK4A87d0GLmFHDE4FNKX0XX1moERHlHiIxpHkaa2a+gwmRXuw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lttlijNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9738A606A331;
	Sun, 13 Dec 2026 20:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lttlijNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FCB1F01568;
	Sun, 13 Dec 2026 20:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193027;
	bh=ocjKXPQtFSOGkIG+eUuqYa5geH+0DskB+k5jjseJcfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lttlijNRZGaR9MW0uHsmHTjRRuD9ebnpwBQIqOhTFf7jiBvr0E7GNtrMwXk+BkGTB
	 kk4IOdv7YISIRHNMhKbZO7WKJZzCy9Dm40FhyKfX09KK3FxueG8Ai6aLVTKxDKbBVz
	 hJ7jPdkmu+YBcqAT8TFDFx3BJN5hR6FY6E6dCaqDyeWdZEfvot1sxgUnknQRVscnkt
	 SmnKwhtqwffo4RAfvz3wwhEqK50jM7xE/BArAPy6J0UpOCEkvIs9Acd5GrfA1Ufm23
	 5oyS8fojboMt5lLVAlNikFt81arooJKPmYfgcHEV1Cyy6utJwxzR5p0ctwkPKsHCJ7
	 YerkKG73dt9iw==
Date: Sun, 13 Dec 2026 20:17:01 +0000
From: Will Deacon <will@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	"moderated list:BROADCOM BCM5301X ARM ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>,
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
	"open list:ARM PMU PROFILING AND DEBUGGING" <linux-perf-users@vger.kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
Message-ID: <ax79Pcoc0R1cE241@willie-the-truck>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
 <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>

On Mon, Dec 07, 2026 at 04:36:29PM -0800, Florian Fainelli wrote:
> On 10/30/26 10:11, Florian Fainelli wrote:
> > Hi Will,
> > 
> > On 10/30/26 05:03, Will Deacon wrote:
> > > Hi Florian,
> > > 
> > > On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
> > > > This patch series adds support for the BCM5301x PMUs which are AXI trace
> > > > engines present in the chip.
> > > 
> > > Do these replace/interact/support the series from Ian at:
> > > 
> > > https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
> > > 
> > > ?
> > 
> > This is a different piece of hardware, I was initially hoping we could
> > cover it using Ian's PMU driver for 2835/2711/2712 but it's really much
> > simpler and different on the BCM5301X SoCs. Thanks for checking though.
> 
> Will, anything I should be doing to get this moving forward? Thanks!

Send beer!

Joking aside, I had to change this driver from tristate to bool when I
applied it because it otherwise breaks arm64 allmodconfig:

  | ERROR: modpost: drivers/perf/bcm5301x_axi_pmu.ko: symbol '__cpuhp_state_add_instance_cpuslocked' undefined!

so please follow-up with a fix for that if you want the thing to be
modular.

Will

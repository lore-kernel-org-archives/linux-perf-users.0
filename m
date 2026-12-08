Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742958;
	b=0cufWk4FVf4CCMcpmJrAVXCVC3HyGDHRbdy/0KsR0zXNiMNH1gJaoCWlQaloYmZ0b7gF
	 He5GNJuaHh9H8BVJ0kyWpuptyLtsaXeezHI9pCA0jRwMVAInl7B7t7zSK0nS4OW05K9QW
	 ZWiz/hJwBIYolPhCZeRBqXaqugk+Zy4j9ZldudOUXJJhyO3S4HDRNRg9M+g6hgvkBV5yc
	 m4g1rqs7VOPyjIaQe9VwWSGbxfnAW4kOoloIAvJ0pGxXGdfaIyg2H5VDsAGDvzrVKp9/m
	 EkDqbBtrXawL+m1HOlo7+1RpL3FpRkOOdGaE2UG4heOMk2c14lqBaqP1OMfySLDWKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yH9ER6jAgw8OS4z9uYv7keYGTuDlfPbdyRwbX1RFKvA=;
	b=vFLjTN0McS4DygahPLHa9Fn9P0ILk+FVRtJCaY47MMWfWv33oa+m5qYhPV7xN2kxS5I6
	 rMqDeFki4z+OBqeGaA9pkzz+axaH5erZA+n9EKJ3p617Wwk8RcWDT3fsYRjwlRC9sZWf9
	 ABk7KlV0+nBbuVRSOXiarBw+l9eKeZ7bXEHpGTAKcd9PfZKTJM/2mSBJaJ0iGSDpUYPxQ
	 GwwX4kQNQAYR5auhMZhqmVUEa9gdJaw5tdVAtV+i+0W3EdHSHd0jI3E1ApxSB8HJkIFF0
	 2sQhC/9PTiyf8a4P/rtxHKryl27cnagcX4X495CRVIDu1q2hN8yVE1pQCdDh1X8Y/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNOfRmE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFC7606A32D;
	Tue,  8 Dec 2026 15:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNOfRmE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD4E1F00A14;
	Tue,  8 Dec 2026 15:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742957;
	bh=yH9ER6jAgw8OS4z9uYv7keYGTuDlfPbdyRwbX1RFKvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNOfRmE5dQ2qTqpTzK6YZnpC7/IFzOrRYTsK5zFP/1yFXL6Cx6aQuK9dSeWDYt8/W
	 mLF4FITBHYoc8P1gKrsgBvQ0MXyvWe4/8J+xkZOENRR1kILjQezy52DdLJCcqPJvV5
	 KJ7A/GpqNhTgIj1gQOjH6caRE2wQEDsA3FwH5EPK3uu7IvEmsHrIKUmDSpKJh3ykm/
	 auquz+RHGrnJLeXkW295xdi/k+JKRdZqcBcXjHPvdOQNGoCveNbRZeycUwerZE/yFB
	 7LpDRuucTwFyaeJzKCQlM/EO6MuY0Opn4LlZ1TLNWD8WUm49y1yTtBgpePgYmkS7Us
	 fdChpeGwCe7uQ==
Date: Tue, 8 Dec 2026 09:15:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-perf-users@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	linux-mips@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	Will Deacon <will@kernel.org>, linux-doc@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>
Subject: Re: [PATCH 1/6] dt-bindings: vendor-prefixes: Add arteris
Message-ID: <179674295465.141585.16929963503553756683.robh@kernel.org>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>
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
In-Reply-To: <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>


On Mon, 30 Nov 2026 14:51:09 +0200, Vladimir Kondratiev wrote:
> Add a vendor prefix entry for Arteris, Inc. (https://www.arteris.com/).
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742939;
	b=exfdcghRquFStXT6Er3/RPwx69Zr5b0dREC7gFdQfl5w3OvZM3x7YrP1bCtugtcEkqUg
	 57kxMKpKiA3e0nhRltvLyacsJC6DXEHlfvL3YbyQ3diZ/b47MlNiEPvlm87Sr8bWqujWS
	 JnwPEULl3HaWiVrY9gdzvFuvC3TFlGNLUFMBMQSVh1YdoahH+pv49YhBLly0rMNUOTvxq
	 eIqop3xukdiHNX38E3Nju13zuBE4/NFNtI+On7W7WOY18C1yP/Ar3In9dt45P21oOoNo4
	 pV/Ck/zpqFCzn5HKmuAuRp17ga6Fc/t9sDEg8dXIC/so4daPluHnjyXZRtBpZGWJpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742939;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M9DKpc9TVCFqQuoqki8L0/gYP7lr30piWA6Z/0chL4g=;
	b=bH4O2tK+M3QytlnY0ix5u4shZUVR1OnLQItp4ulKUiQ2U5YQZn1cngWzj9T9uw0xiddE
	 UwJMgjjSBLfINtH8IXFDuG7XSXEW6YLfSaSg1LfJ8NWArmCeutNCABi/je0muqFBvEL9B
	 BxIhtllf0Kc2cVVHpL+F00a06qPIwcSVTRirWAVlmjfpbek3X4PgL7Ji59LRnQQGjWcIw
	 RXsvtsPUmKpUccmdSATl06/qH+Ts+1k6ld0BIwC1ujmtIzd9GcOo+qP/oWcFj3l8lq+GK
	 PwLMFT+CZ4UmtcEAbyNBD9pbKk3Fxkf44z+3RvDMSyXQaEcIv0RfewMnp89fEua9lMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKRnSqIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C681606A31D;
	Tue,  8 Dec 2026 15:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKRnSqIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF441F00936;
	Tue,  8 Dec 2026 15:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742938;
	bh=M9DKpc9TVCFqQuoqki8L0/gYP7lr30piWA6Z/0chL4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LKRnSqISTH+XMBIUqOBWHAcqW7TuD3zwH1dpviuB0Ud3wRLn18sWKcQs788FHtgEp
	 sFn11nnU86LRuBCxXB7x+9JpskqOSGS4H7RkeQ2xbFn68vx8a7wa+Hz+D/iZsXs9lk
	 Ab7meVBrXqoppDYxbOU1eOraRW++XkHpOvnOw5NPTv5IJgwufXRr4a03+EAF/jT1vW
	 voGH43jQiVFuS13QFaCqNCI637AoYcZvUqdJ+MtcY32xTgYFSJ76ZOPZ9GZ1eEdGwX
	 9xkOsf1biVRlsl2e48v5+q5QMu8idAoCff/mg2v9mwMoPgexVAjOpfQuo9F28XpAlB
	 +W3nUAm8Xq3hg==
Date: Tue, 8 Dec 2026 09:15:36 -0600
From: Rob Herring <robh@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: perf: Add Arteris FlexNoC interconnect
Message-ID: <20261208151536.GA89448-robh@kernel.org>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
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
In-Reply-To: <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>

On Mon, Nov 30, 2026 at 02:51:10PM +0200, Vladimir Kondratiev wrote:
> Add a Device Tree binding for the Arteris FlexNoC interconnect used by
> the performance monitoring driver. Each node describes a single service-
> network register range where hardware units (including packet probes) are
> discovered at runtime.
> 
> Document the optional "arteris,counter-bits" property for counter widths
> that cannot be read back from hardware, and the optional "label"
> property used to name the resulting PMUs.
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  .../devicetree/bindings/perf/arteris,flexnoc.yaml  | 74 ++++++++++++++++++++++
>  1 file changed, 74 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
> new file mode 100644
> index 000000000000..ed8f68da7062
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/perf/arteris,flexnoc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Arteris FlexNoC interconnect
> +
> +maintainers:
> +  - Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> +
> +description:
> +  An Arteris FlexNoC interconnect gives run-time access to the registers of
> +  its hardware units, such as observation probes, sideband managers and error
> +  loggers, through a service network. The units are mapped one after the
> +  other in a single register range, in blocks of 128 to 1024 bytes, each
> +  starting with the same identification registers. Units are discovered by
> +  reading those registers; a SoC usually has several FlexNoC instances, each
> +  with its own set of units. Packet probes with statistics counters are
> +  exposed as performance monitoring units.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - mobileye,eyeq6h-flexnoc
> +          - const: arteris,flexnoc
> +      - const: arteris,flexnoc

Drop the single compatible.

Rob

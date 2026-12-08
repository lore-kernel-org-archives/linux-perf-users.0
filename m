Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690196;
	b=Nb4rEeHuKnyOhUKXsv96ypIySbtCkgMcr5KMCy4rgMFoTfq6t7x24LNco1bsuOQNSR0N
	 jr2uBVVUIkQmDdIzma9V3f8Y1cD22CG0FuaU7nL0WsZ+xgQlaPaxUEXg16pHMkunUC579
	 zqwaVr2/w153aV24CJhAFtJIiNaM91vJpP1672fb7cVBX+XiCs7qaO6gBTw43yfQgeQGu
	 LYi5iQkinqjNwbdKNppkPZGROvYom1+yjEKOiKOw1s5DI+bW4O4EkNsXbpSj3Ll3O35V6
	 8ax220GLXUyeYcnUIFV1Mkd9xSH2htjcLOY0Ubaz9dAFyyZh6Xsj8ZUkbnFCp4wWLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
	b=Mwv7JDW8Xik4bDxFL7kf13F+rM1YqCe6taN4/DxQ1jAKA+8fM1cHJCXjtQq4hT6dcvMO
	 37tiBZyE761WI1A0dYgt0505HLCb+O/Ik05bpS4e1sfVK6eeyJVIjQQsgSjlvJmkNGlwz
	 8WYwiITUGl6IXEMGphaCOTiidNn93pRCJSriGX3K4EpWYIb0HryR9fevUwb/Cjers5YVC
	 wJ2Lt6dFBNA4FmH6nv1PFPVAic6oLgJWMEEttQeIAJXd7sMIsfq32jeCAYWqiAs2MGv97
	 q8teMA6akz/dz4ep7R+DZfh06DypJlfUID6HfpFqs2yigzl3fmJvui0NXuUslAXHbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0869C606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 00:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0869C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2668100a91.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690195; x=1797294995;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=BaLZCGCVHP9ApuDbYzVfqbaUNVBLJOEGTUDQY9EOESMd0/jZcb9zzMzruyp1kNFawN
         q8+Z94fjA+3rPGEQx/wLwEmndKNP53OSbOVztzkqCecDnfazXjXUwSBQ12T5t5qScG1P
         1Ts5sPNn7abEKHL/k3Jv2lay8AANfl2E1EeCtwxx18GqdEwF/ure+V5PdHI32fiWPsbe
         IxKz7eILBSmmY0GT2LZ9XFdCUkV3CGmdLRIBzRxrmx2zVaXrgmSLCMTrJBz110zUub/r
         GsCR4yqWAuvXnwVHPtri3HELYV92J7nmpZT3RBA1G6b3gPuKNk9BVD3y1xBloRQBA2YE
         sVOw==
X-Forwarded-Encrypted: i=1; AL+hErFVlYQvTCWkvyTc8j4amuj39SB20uYiqP9zM0PMRcUT3orMWu1OfRhFEoetRWehFbgrVgGm99P6VW+AsEWYkZAV@vger.kernel.org
X-Gm-Message-State: AB4q+uFp1GgrAwzJHAfBfEDtQYc8I9DAm5Heg8tzgAIR3wAsgtL6pWj7
	uA8q/a2g9XdSn+T7VY5/39ey2dETGuUPlYrgHIUz1RF4iz/HOl3x5Fl8LceHqO7mS/Ddc+wNSlk
	7iifWzR62Iy8/4J3fgI25FO3dQ47gNxXwWTVWdJtd2f+y/zKBkgIVwleJvyUIFgQlLcBpAME9GF
	RGVSSYAtbpOl2rgO1zQlnYAqyy24Z0DexKCqJ098P3e05j5bR241kVJ+rrFFWtlbBg0mqnO4Ibo
	8jhEuvyDNPcWg12qW1xLlJTyIPJIw==
X-Gm-Gg: AZFdTZcEQkwprqA3G+AHcU6EjYhu5wRDg5o9I8yL/oWrEZWdP/K4bQ/cMlD+PdhwF78
	D0iouveUz3z5egqge0T+WwfNdYQ9VNISvp8JQ+PksfQ/aDgM6Wzu/hqtpcKPDdq0aZ6WVFPgZMM
	fzeAAj1FKHPpCAvCXauby5yUOjY9EPhGRK+Ps/HiGXKUh8RX2tJJFB1fsMc32MjaWwfrpZB6IeU
	mPViQTiwKo78WvLcmBtV56kVLiVQ1vSRqT+uFu/H+v6rMQ4i5N8N5+j1TiJAVNa085eh/tATuRc
	DhHzTEQKbJQT6ULgNd+9kCoh+qFckjLikzLnirOHwO8zKvGom7FBhnKjjqdS0sUnf8TwonHgPyU
	EKoO+lW9frsvwMkW4AzFd76TMBcleCzbNh3tQXbiNnb6Ez/BpD4fsh/QPCuX6dYPYlrB/IXE5HU
	mDGZcIYUaWCJ6K3yfCDSRmbBMDD9vmB/a/X8eqAFHA
X-Received: by 2002:a17:90b:384e:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b5e053869cmr10138661a91.6.1796690195304;
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd044ecsm690219a91.1.2026.12.07.16.36.34
        for <linux-perf-users@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1201187b3a.2
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 16:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796690193; x=1797294993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=YCA4t+o4JnLCUms1skXNW37V53zlQ/b5g97X0/e6hZMkg3pu9PSY4Sqpwuj532vKwj
         A39X97WiFrFf7b8hXbyYQvwNOUgElJepkPupXMIWDyJ+G5w1tuqFKVAk1gpysL5v1R8Z
         54l9nq/OL3FwFh5G1n2mu/RXW4ukjAwFAtplk=
X-Forwarded-Encrypted: i=1; AL+hErH0ZOnvPgD1d/wAQs7tcSXodoZpXjv0YdbcGu9TZPXaGgZmBtNCmkQp2X1aTEqLNWL8mrapyZ21iS/WY13uEl7w@vger.kernel.org
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688265b3a.35.1796690193199;
        Mon, 07 Dec 2026 16:36:33 -0800 (PST)
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688249b3a.35.1796690192701;
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6859087b3a.12.2026.12.07.16.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Message-ID: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
Date: Mon, 7 Dec 2026 16:36:29 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Will Deacon <will@kernel.org>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Besar Wicaksono <bwicaksono@nvidia.com>,
 Ilkka Koskinen <ilkka@os.amperecomputing.com>,
 "moderated list:BROADCOM BCM5301X ARM ARCHITECTURE"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 "open list:ARM PMU PROFILING AND DEBUGGING"
 <linux-perf-users@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Language: en-US, fr-FR
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 10/30/26 10:11, Florian Fainelli wrote:
> Hi Will,
> 
> On 10/30/26 05:03, Will Deacon wrote:
>> Hi Florian,
>>
>> On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
>>> This patch series adds support for the BCM5301x PMUs which are AXI trace
>>> engines present in the chip.
>>
>> Do these replace/interact/support the series from Ian at:
>>
>> https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
>>
>> ?
> 
> This is a different piece of hardware, I was initially hoping we could 
> cover it using Ian's PMU driver for 2835/2711/2712 but it's really much 
> simpler and different on the BCM5301X SoCs. Thanks for checking though.

Will, anything I should be doing to get this moving forward? Thanks!
-- 
Florian

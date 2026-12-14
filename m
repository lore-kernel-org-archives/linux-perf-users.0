Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272853;
	b=mZLQzHKgG/JEHr/NWU+oAmEndEKp9PleSb3P7Ly3Xpfu/siUxb8c5WvEuJq6R826jMI1
	 VeEvIcdfrBIKDHAOwMNs3h16sqawBz1y0JELJ9OppGM/IXScMd6iQosS9KOJdfuhyZa3q
	 2LRgKbS60mJVauqZS6sWEUSb7w530J8viDBYHE8IiUfj3zO31LUE9vfT9MVFy+3gy03qK
	 4tuyyoDva7hIwo+JzPEAfMd7Naf5lPoxZ5/36tRMHsqhAACruoCXTxSFcdC/YtpDDh2gW
	 SIbFZxXD2TOWU20WEui9vxziRpYGiupRlDtfifXZPOHpF2AXoLyc3z81bhXEeBDP22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272853;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
	b=Q1/lvPVxuI17iDSB0f9Rpz8SgFcDEc3P0kHnXFE1prIt13IVh3G5m9pj5F/ZVFMEadNv
	 +9Ys11oeD+KOQU/yGZa+9nlEANsN6Q/jr8BtI8NwHdmvOjUGCZS/Q+zRBw+LtqwdVeygI
	 hdGACRvgrcu55z2bU45C1djoobn5spJdlLPwILN4XE9HjMRvULT9srs/jRt8b4Ut4ITNt
	 nZCe5T3HQHTZVcexxlPTSmckYohpvBtJckwJOx78XINCCj8CkxO7qTa6UNnRLfEcnbAYY
	 lZ0XyKUOZRL2JZPEXOOIFALxE0NImFnsDdU+HtPg4Q4STzn+q8/TD5OBXDQ2eikVoKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D410606A326
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D410606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce12248de51so1441979a12.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:27:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272853; x=1797877653;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=JW6adVNexpS3lGCiPfijxyflewctiXutP2NkjCDCs6OU5extLsyTZN231OikU2u/GF
         pHH2NSPQEUuuzcyyiw6+tzwMYT39AJy86Dbq2FsmPPHkWnl5nizPLPGgzCsSVVhrdbzS
         3iIl4ztHNVOAgpnSp4ddOOXYUXdKg4ajF3TBs6Y3n26ZAvvuoa2jvECFO8jqfOexNLaH
         k1RMr5AZf6S/C8kt+qGKWy/TlbzC5lk/H0pFB4NDkZagHhGfLbGNxe+hzmNkoeGlPGjW
         Wnqbuc1UEmt1PRY7UcDx3YvQeYjLWpc0nEKfwSU188BkBspy3Wpr0zOhd2vKeBFdayi0
         Fsbw==
X-Forwarded-Encrypted: i=1; AL+hErGQVhp0ailDO3Z4TNuy7q2xXe2ZvC31UzHPqglZHwta7ndWGHITmOimTsKc2CevebRFxUTESWYDn6EVs8eZ5Ksk@vger.kernel.org
X-Gm-Message-State: AB4q+uEhDYv/7FMiisaP8J0iYIdQS3vVlq1/cV/nqxaWVV57HsCpzM32
	GrgIDTAgi81KlF0+n+XYuG8iW+RqGy/JNQ68ivF2yoEkEOTe3Bc77sIX3icBjHyOzO0lVJttbFi
	ylkfG6qI3KRGmGa0+wUGcbh8g4nE2Ue3QJtUMDkOISCGYZNtz/hefuVqaJ1fMFIHvpESAgVsPkl
	DRgr/a6h3eXWhGzSAGWDM7tRP9bqVkCuN5yLo2AZlQ8SmbnbtFUksOp0xx9VESkfFE9CIklox2H
	EdfeHWpZe+oKJrYongMjoDNf5kbUw==
X-Gm-Gg: AZFdTZdrWqZ/a1nf9o0TXSSXN0JnW01Lb7pQCsYp6/I3M0tOHDpQ0J6PvaneewfZOMz
	75q3tRDFT4v4wB0EersY/dQQIBKZ1WG52wSxtvXEMwtqjKrxvNW0jKem+/ypqvimb1j/vFzgdcX
	/JV/zRiraVuiqwdK7h5tA9nB2SZMMp9XXmezjB7ecbZbwIDwuWooDHsY5NmaAB/VQxI+RDJ793D
	c0ALznHiQ1ff/fdr4qg92+Vz4LJzbvYRwoBVlYUem8qJPt4MXLBgYtmLaIGRRIOTHfMvT6G224H
	OXpLdpFnzHB5jCkn9jzcq5nXcdEPC1p2T7ps6BPL93qjg4DNfAodO0aRhle/aZeHZZ3Iyvp6JcE
	T5JpQI0YNQZSZ2I+HltetYWhqU/PtY2E+eJZd8sc0OQEbJNUDS7AZS0qmCwAlO8BUFYqtNw6A41
	IReW3mpQKbwjEeqbDxSUz5fyUxnzdLCiBCyUim7w==
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3986455a91.1.1797272852598;
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b91484absm3072860a91.0.2026.12.14.10.27.32
        for <linux-perf-users@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so2196549a12.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272850; x=1797877650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=WuBqoX4h5u48YDJs0fXuB4Zb96NoVgd4VQLEtYm5inP2+Sv/YF+g1su2gEayc7OL+h
         1FZRlSHhTfhzsinff314ndIl8j3fUsryvEvmkeIKSoJSNPzgwPjP44WMhG7SZT+kVmV9
         37CARLFLq3ATc8qClwAong5XkmEvftpaWXk2g=
X-Forwarded-Encrypted: i=1; AL+hErH/zYW8gUK7Yxnz3XB3PJh9XM+CA8pKFySaCprFv6NyT5BmAHx8qVOtwIHnWMeA9zgoRnaWINeiBeJke3WAai5n@vger.kernel.org
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358459637.24.1797272850477;
        Mon, 14 Dec 2026 10:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358423637.24.1797272849954;
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd907sm4336407a12.9.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Message-ID: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
Date: Mon, 14 Dec 2026 10:27:26 -0800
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
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Ian Rogers <irogers@google.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: Dom Cobley <popcornmix@gmail.com>,
 Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261109080126.417161-1-irogers@google.com>
 <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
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
In-Reply-To: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi Ian,

On 12/13/26 17:38, Ian Rogers wrote:
> On Mon, Nov 9, 2026 at 12:01 AM Ian Rogers <irogers@google.com> wrote:
>>
>> Motivation & Background
>> =======================
>> Currently, Linux lacks a standard perf-API compatible driver for the
>> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
>> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
>> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
>> integration with standard Linux perf tooling (`perf stat`, `perf list`,
>> etc.).
> 
> Hi,
> 
> Friendly ping on this v19 series after five weeks:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/
> 
> Current status:
> - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> - All three patches passed Sashiko review with no issues.
> - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
>    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
>    and another contributor independently reproduced the v18 multiplexing
>    timer starvation on BCM2712 D0 and verified the v19 fix restores the
>    100 ms polling cadence:
>    https://github.com/raspberrypi/linux/pull/7671
> 
> One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> message limit), though it is archived on linux-perf-users/devicetree:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@google.com/

I am intending to give this a try on the Pi 4 and will let you know how 
it goes. Would appreciate if you could also submit the DTS patches at 
some point?
-- 
Florian

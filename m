Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756994;
	b=bxRPngKwNt0JC7HqSMnx4GzhyJCCZLGDpNFEFnWi35JNpTee3mOhNGxXtVR/Mz5DLWsZ
	 HkH6VEERKB4ZcjVZ8OaXHmMOw+N55145TRnxG/AjI53qwUoOXGbqoHkSEnVP2j0tqo+41
	 8u6Pl2q0n7DAa2K8chI4bxviFrXZaF3P6yvqAb6/oGUoYaZi1JjnWgsFG1VQXS98KiGX/
	 Owg3QgYUhXpuTSPgBiha5zQC9e/Ff0Mc5oIm1WUNLNeyHI0gGFCW1kUBx0IiZuSWGWVz0
	 p6gArdeSa+LbU3hXgEOVQ4ZnQ2srB/puj4rrO2YNf8rIo1dSnvW5QhRIzV9hF4aYqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756994;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=vFy24OcdYYXND712E/LFVSQFgmt9vM/7bS4PLPLVwyU=;
	b=gTuMLyB0y9J7Ij+sYcQnvtxNsKW9FisVznuHRfp2DNxxhpsm/BZDkAJIv14DFYh8hMbF
	 Py7+ZktiJW8fjnjeEYDRNsXPwOk7luMilu1b5WMYKe0JHq1D44eRsWp/Nodd+7HnRq5Ts
	 oYELTXUuVkdwGmxPb+UwkSErGY8Vfm7wL1knEPaa2TjIIBlqU+cXPCTAMW6f2pXUeHgSM
	 kQ9AzFgixZJLkhA4Et/+inbss16YcVqB4uaBlil3SiWv/ujCw+iGJdg/lZ9WWjxTYQCJL
	 NL85M77nmVPVk0mYN+b7jDVjA0ONtCN9c0HelzhNACQ8mEDOzijavoNqDJVEf1S/1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rld7Q1Ed;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70B8606A31D;
	Tue,  8 Dec 2026 19:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rld7Q1Ed
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id axboxVRjRyb4Yb0ZVxwu2y; Tue, 08 Dec 2026 19:09:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b0ZUxQOKa2M28b0ZUxquyD; Tue, 08 Dec 2026 19:09:52 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b185601
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=l0hiEBf7AAAA:8
 a=3OfnbWqpRXkE7MXKp-4A:9 a=CjuIK1q_8ugA:10 a=ynCB8LqupOr-u-Kv-6Up:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vFy24OcdYYXND712E/LFVSQFgmt9vM/7bS4PLPLVwyU=; b=Rld7Q1EdpMS4k2NLy7CiQ28sxl
	yBtPOfh2Fv7Ngw7jHLjVMlF/USQy3LwLWSoeiWk+y3kpM+6Atq6k3e++Ds09l47sYW61YMhhbYRHS
	dk9Gu49ofUTzKMqjFYKe11I+6Llc9s14f1+RM/u+LsLbsvowzNuFZdeSTke1iJRx8t4NUCih/A+Lk
	NDK5mmSHe/+cyMkAVkUYvi4GUSfJjTnoe/p3OL5pnWC0ZTaV+RTN4I6gRgd3CecEHedtjwiOY6t1G
	xGIWOz0iV/pEjUMf/tn0UG+tr7C8SSzKZpT37w5cVQOg0Nydk180Uh3PCTsCTQ7eaJmLHT1ia+OOq
	htjNN2sg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41196 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazSG-00000001BBR-3OGB;
	Tue, 08 Dec 2026 23:28:20 +0530
Date: Tue, 8 Dec 2026 09:58:19 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: cy_huang@richtek.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Sanman Pradhan <psanman@juniper.net>,
	Ashish Yadav <ashish.yadav@infineon.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Colin Huang <u8813345@gmail.com>, Vincent Jardin <vjardin@free.fr>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Ziming Zhu <ziming.zhu@silergycorp.com>,
	Carlos Jones Jr <carlosjr.jones@analog.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Charles Hsu <hsu.yungteng@gmail.com>,
	Brian Chiang <chiang.brian@inventec.com>, oliver_tai@richtek.com,
	lucas_tsai@richtek.com, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek
 RTQ2886B
Message-ID: <59892ac6-298c-41f4-aef0-ceb11fa3f676@roeck-us.net>
References: <cover.1796191594.git.cy_huang@richtek.com>
 <54aeb8c233f43c695394f38327c07dd8af462932.1796191596.git.cy_huang@richtek.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54aeb8c233f43c695394f38327c07dd8af462932.1796191596.git.cy_huang@richtek.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazSG-00000001BBR-3OGB
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:41196
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 0
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP9pkpQuhRbS7wpzq8MhAUzszPxr9qHgDzd9jPTlNjZGPH9ANl88w8xkyVfxXDrUHMigMiolqQDxlD4nxP0uQTRJJ9Dq+xEhJx7HIiX6cf7SMIWkKBiF
 mJcvU/6ioX4ZiMqGQVrVbHkP+FTmpqLOhBJAzvPxyDT8NBUyDYsWLZE5k/ZJA/Ahpz/3fCVJKDDZDC5R0XrCd/yMwjCeqSmfyYSgH1Jkij/F/hH2UVpRHtwn
 EcAM+qsEkqdoheQYOHd4+6l5v1ef2GhgUCUovGXwjiROGO8mI9YFLqoi2nq9Mwj+nEXBjbaFfONY8yKDFpi+lQ==

On Wed, Dec 02, 2026 at 02:13:06PM +0800, cy_huang@richtek.com wrote:
> From: ChiYuan Huang <cy_huang@richtek.com>
> 
> Add a PMBus driver for the Richtek RTQ2886B single-output
> synchronous buck regulator.
> 
> The RTQ2880B and RTQ2882B are register-compatible derivatives of
> the RTQ2886B and are supported by the same driver.
> 
> Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>

Applied.

Thanks,
Guenter

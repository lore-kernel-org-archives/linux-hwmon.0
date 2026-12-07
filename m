Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685877;
	b=A7gS7TkoAP7h+fFrjSF+A0zuDqIZDKAbZY4/seh1NvVFq7yo5pxKinggQ7Qwwk7+XSfn
	 izu7bVKrVwVAFA7663UP+v0PcBD/Bdn2e3Q2HQ6PJuWc1ZEALeMRTxeIdYyuZi+cjit1z
	 EbxnlJ1j/Gy9PvF7T6GEC6JS/JnTOs3hEWlca7IRU06OoQCUmaXlktqj00mseZHI59ZvD
	 ChamT8PMuEdyKgDUgAgDS0o1P0H6D6xWr38c7MotStECFSgDH+iEhTAYC6nnNouI4oFQH
	 4J+R1AzAheJC1Lhhq7vBFnJ6naHnyiachHjSMZAOAUZoozqS+mDOuyiZuaAQ5s4NbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685877;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=YL+C3ne4dZK5BClfSdQbjrRudnkZki0VWZRnIz6HH14=;
	b=LsGRThy6qyf9hkm/pu3+vnyyDtbwJ8pNFrTD6x9A+EbVF9OFbDCfTY8Ap2Y6Q4ZfiwL9
	 V8u0uKf+Wy/w5dfmNJaa/uGq2ZhpiIh8WQXjunnNAwI2CiibJpEyf977Sq3Xic0yWbmUN
	 blhgd+odxcpmC9Ea8SrF71YTPqjWKpnkGeaQGMAYTlbk98hbzumW0TyHg87L30Qj8GX0V
	 r7kAdFes+PAHZn/VYgjJ05I8c+0RtxZPazqw8ZsgcWPpVZDFY5lVAIsXun8amoG/AfxjS
	 WN6wPgVz/6Yiba3J+4W1Fp8zOTvx4y+q5ve/dchRXT6NLekCid2nUJQyFzhfbv3BV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=im50sYJC;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFE2606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 23:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=im50sYJC
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ab1xxKHhzX1kwai4Txjm5z; Mon, 07 Dec 2026 23:24:37 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai4SxhGg1ZHbuai4Sxvayu; Mon, 07 Dec 2026 23:24:37 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b174035
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=08EW6UB1dOAvPoiPLKMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=YL+C3ne4dZK5BClfSdQbjrRudnkZki0VWZRnIz6HH14=; b=im50sYJCMyjn9GchBWQcOa+YWQ
	F85uDzhRltul86byLmn2e9L4v0rTOqiOzirednUvU4H0NzH+a0GE4z13bx1CRzT4MMUdi+VyHGx0g
	P/9Kc16AabTfmroQrRWGqL01L+3JTtwpjOk0JFtTG63oSdb73S5atzxs0nMHEm0ulQ1s6vWw11XhW
	ldCXmgXbVkPT58+8GhH3GS3EuKGPUIPW9AwCo5mYw9U1Zay9VbqOapVwMHYHYKEm/CbsLg2tCbmkE
	I3s+e8ulACo9V1o2qPzuvIMYf40OR43Jbey7/6YBSUnCKlE2mByraXZpVCS48/lr5b/tHxiiRROF8
	B7rJy2Hw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47490 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai4S-00000000Nb9-10Ct;
	Tue, 08 Dec 2026 04:54:36 +0530
Date: Mon, 7 Dec 2026 15:24:35 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bruno Thomsen <bruno.thomsen@gmail.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 2/2] hwmon: (tmp401) add channel label support
Message-ID: <a18566d6-7fb5-4c03-9c26-045d92c6af4a@roeck-us.net>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
 <20261206163717.13924-2-bruno.thomsen@gmail.com>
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
In-Reply-To: <20261206163717.13924-2-bruno.thomsen@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai4S-00000000Nb9-10Ct
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47490
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIfkHsCxtQVUvOUOLZb6O/BMfa7Q8oVJM2/2uS3lN9BR8q8IJiufep1SJ1oiwVGMlgGIJTgci5RGCY2CK+ggMIuXPgtCBJTmhh/IAmlz912usJcClK79
 aY7q/r+gyshHTWkUTe3SXkZLljudQAjlLzDovccoFBHczmp39+Kto3Utvn9zFgqNSdQsngesXzRzTHMPMq1CCPviU8n1i++AtHB8EIm3gUog18Hih/cZ85k2

On Sun, Dec 06, 2026 at 05:37:17PM +0100, Bruno Thomsen wrote:
> Read the optional per-channel label from the device tree and expose it
> through tempX_label, so user space can select a temperature sensor by
> the name the board gives it instead of hardcoding a sysfs index.
> 
> The channel index comes from the child node reg property. Reject a reg
> value that the detected chip does not implement, since only TMP432 has
> a second remote channel; accepting it would add a tempX_label with no
> matching tempX_input.
> 
> This mirrors what lm90 already does.
> 
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>

Applied.

Thanks,
Guenter

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758199;
	b=1pizHIT3Q/mzgc6fFVP0/lT4abyMqbiVeSefKCw3uOV58GVja/c/GKRbF9JPBhRs1rDD
	 9xH6mBqLDozAHSeJKLbKi6BQa32oS4dJ+Z4UE6QBdfzi06xA5LgOwrw0aan8an2a2J/Xd
	 DR8LE9u/gNcJ0nsZzIzhctFKy6alwgcg4O6s43H12Cq8trwNNi1oTnWDaK7vO5E4nWI6a
	 rZ2rLmHoodlZpsIuoJSUnMUZNhjibrRsoHl3ktZRc50089h4xRtmTZzTic0fiRdqHQyaz
	 RTSstVRVP83OpcVc+WYEAE/LIK6xbf7q8XpMWmn1TDu+UUbtitdh4V7wB+zfJy7ISrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758199;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=3tMtdKCcHEH8gaqgb7UrP2n+7Gd15Xx8d5ueUsiECAA=;
	b=CcpZzBenKBPw0NWU7M6g4eqsgMGRYeo2c4ckN4oewY9LjGuSE4IRvqQSPRNhQoDDIXUE
	 EjQ0SoBkqavbAdFvV03wb0lylUp5FGfJCPiuxvVfGc2RARHNjrwV+yhLtfg+Zjp9KIhxd
	 MxdFCULhgo1342l/GhdCTS0J6ChsM2bzhbGzJPC/Wb8GmhWYt8J1rLz4qM5VlB8AAtr63
	 cTeZ1CywbHGwYuJwGgvwMcP7YtQl2BKgFQ5wrye8G3rGf3xUNrPYWFom3Pa5wlnSicj6w
	 0/BJKOE9IAFSGfn5ZILex+o6xquQnMFzqqSjYA7PZRJgNxMeOOhBdciNIfk8jIquSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=t0ZqLvHx;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B121606A31D;
	Tue,  8 Dec 2026 19:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B121606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=t0ZqLvHx
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id azXixW3VPyb4Yb0sxxx4v4; Tue, 08 Dec 2026 19:29:59 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b0swx1x4eqJ31b0swx5D2k; Tue, 08 Dec 2026 19:29:58 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b185ab7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=l0hiEBf7AAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=ynCB8LqupOr-u-Kv-6Up:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3tMtdKCcHEH8gaqgb7UrP2n+7Gd15Xx8d5ueUsiECAA=; b=t0ZqLvHxL5OBtORUxWw1Qr8hvN
	k/aIToCgZCdoD7GODPu9URLcvE+QN22ESlW2ah+pAtMf4+JhIa0orsYpjIoG3WQHBmtmIo46JBy9i
	XpmXGeUEIQcSisIFKM90CU3dkQ3NMDiuOCbvBzXwQT8HcqVa2/tNTl/dB+4FRpBhosBkj391cAcZv
	z6SNpVQ0AWbvS3mWkzQRDEC3JdRKBhM1CrOArRKumwN97nt8qT1oYM8jJL5sLNqfStRx7IWt8jPLi
	PzfwODVDhEX2hIj73lPwjbEjUuu8S3mkAwHPfW0ER9wMU7n6dlROj9d5OWTWQY2q+G3OU98ovttO7
	aPJIXzgA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55622 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazRZ-00000001Aa5-1TtP;
	Tue, 08 Dec 2026 23:27:37 +0530
Date: Tue, 8 Dec 2026 09:57:36 -0800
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
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek
 RTQ2886B support
Message-ID: <f02c1db8-aeb8-4717-8622-e4b80a581a80@roeck-us.net>
References: <cover.1796191594.git.cy_huang@richtek.com>
 <3232ef067b6d4dd6028fe47c1906031aa7e01dce.1796191596.git.cy_huang@richtek.com>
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
In-Reply-To: <3232ef067b6d4dd6028fe47c1906031aa7e01dce.1796191596.git.cy_huang@richtek.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazRZ-00000001Aa5-1TtP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:55622
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 0
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOWrk+yx+6NZst51zBLY5MClOp5WFOFhUKCuy2KLRvD//CUX+ATfWU2omwtu1RkCuAImsG5pVNAnVmzsZA5zI3zUqRjqNiduh5D9ZR7/drD6FOTGTYfn
 hFRVN/uw806faWYeSBSAvF7Kk37SvMm9AFSZhZZh5BaGk1NbLl8+tWeKlXZO+IHRyotKVl1MyfcIeWjVFiybVoDQHVm0nwVjQzEg45Fe//Y8cVjw4vxIbPFX
 xaSMPqXwMZMpL6nuN3rRBoM9R5N1CLcvYUthm+1bPqpwtx7bBbmw7wPYqitJz8myKzJGgMB5R53gUsDJRLh4frndWaHvaxCl+Es0H/iSk46kEBuf1UDF2+35
 ngk+lATd

On Wed, Dec 02, 2026 at 02:13:05PM +0800, cy_huang@richtek.com wrote:
> From: ChiYuan Huang <cy_huang@richtek.com>
> 
> Add a Devicetree binding schema for the Richtek RTQ2886B PMBus
> buck regulator.
> 
> The RTQ2880B and RTQ2882B are register-compatible derivatives of the
> RTQ2886B and use "richtek,rtq2886b" as a fallback compatible string.
> 
> Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter

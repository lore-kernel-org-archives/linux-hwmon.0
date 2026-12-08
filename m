Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747638;
	b=wLfJsY/xJzBNXDQvMDPNg0bpt2iieOCgT1Og2M2NUJt/0Q8ezI1ZJQGLJOGNRdlhiPVn
	 GfdFPp0f7fwoixp8k21oci1C//gbXbcjOnnqTbLs2RSJG7PxZFMr+reX234fio7+vkH0B
	 KqJFDhUI7EwWEI+TcPQLQTtkyJ7bZTG94FMH9a1VQssMLyuMqv8GY3GyRjBdJCYUUhbwn
	 WMZOs1K36CESDCIg9Ny5tiz83Itrxz5tQmRp5+6lZ2qk8fALjTq+jf4PXf6fHziGAmjVd
	 pM9rN5Ch+ZbE5gpHleIirb3nOlLQI8vUgjU2FkYWHs/qP4ZQ0q1mDwugLIhIeCcCLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747638;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=BFXwsh9xtJD8IvYuREYSgg68jK75FnndiRmQmOxH3wk=;
	b=n2xduUPNYi2E8sKxOm8YEDeYkDOV7AF1CWSnwBZr2AqqKMAHwa6e374Cf74BQ8K0OLn6
	 CwsT+7KidZJQWRu4dWlwW6rKln6Y0kk+qdh5reacON/awzeuJHjdYtM67lveNqo8FRIB5
	 S6K8lAmBB7jQFYMAoFfqfrP4+qJBQvSoL2QbXeeGuqg6Yi4Xc1tHFE5hK2x+2PByU3ONH
	 npYbO/JspC7o4SEQnsz7W14KfmKOUlmaOZ82iyb0nEdaPwhI44TcBZzvVPjTX3faU+2OY
	 A28M8PzuN1rOZt8n7WgmAxnJ+cRddRA189xYM/6hnWT/FkacBMOpZzkrjVycI3Pntdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="c/EChArt";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DFA606A33C
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 16:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DFA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=c/EChArt
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id ay3JxDMwiVK9Uay8bx1L1d; Tue, 08 Dec 2026 16:33:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ay8axrMscxnYNay8bxEJn7; Tue, 08 Dec 2026 16:33:57 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b183175
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=pGLkceISAAAA:8 a=OuAmwvBVB4QLGzSgVT8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=BFXwsh9xtJD8IvYuREYSgg68jK75FnndiRmQmOxH3wk=; b=c/EChArtvpRK
	zhnajRFkny74ZsGoQ6YBzNyU8PiaJ2nQDvlDu2EMAkXCGp2q1rj3UcIx3CQBktaOK3f/6stbZn5Zw
	iROnZOA4PqknRe+J2GGwqOzCoUPcBA0Iz5aJByCca0LqbHt2yrWFpRaywGvdwp23OdVZDqDRVYXcS
	F8eFvqYgvxGSEfUjSacKOrPWzCdqSxM+N644o1MQEs2yD1RlFd6R3ORc12yHzevkRqeCI+07GI1iR
	PAupsVXemuRitKXEUkodcSuY/wis0i0fG0bCxzwrA4EDQjzHUQA9JtAghfpTP9nl4aZBkN3T6kSoD
	ufCByQz8yk7DVkjxi3pLtg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60064 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xay8a-00000000RPK-2BAK;
	Tue, 08 Dec 2026 22:03:56 +0530
Date: Tue, 8 Dec 2026 08:33:55 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: asafbertizlioglu@gmail.com, sashiko-reviews@lists.linux.dev,
	bakshansky.lists@gmail.com, sashiko-bot@kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
Message-ID: <50d13099-fe4f-4bcd-92ef-84ebf39b66e5@roeck-us.net>
References: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xay8a-00000000RPK-2BAK
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60064
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 20
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFw4q1KXaG8TdTqvSKk3QF0im8VYvBG58yv2Y25EjXn/UPs6kEP4px03tvmdB7nIT0eB6ijkfcCQRSeqFyH568a4ZP9k+SmjdxVqR4u1q+7MQrR4rB+2
 I5QOlR5kCmU0P6Of/XIOFaNZ+lG3jQvlzHbxjFm7Xll/Dd4ArIUjMxqLYMf2gQdsoAzuxMRiCksvILTLl2hfDUXAiOz6uyF8k1MH7iBCE5XC3i1rPXFiemOy

On Mon, Dec 07, 2026 at 05:10:48PM +1100, Aveline Noir wrote:
> Core temp_data pointers are kept in pdata->core_data[], and each core
> takes a slot from an IDA bounded by the array size. The number of cores
> isn't known when the array is allocated, so its size has to be a safe
> upper bound.
> 
> The array is only used to find a core's temp_data when a CPU goes
> offline. Put core temp_data on a list in platform_data instead, and
> drop the array, the IDA and nr_cores. With index gone, add is_pkg_data
> to mark the package temp_data.
> 
> No functional change intended.
> 
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
> Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Applied.

Thanks,
Guenter

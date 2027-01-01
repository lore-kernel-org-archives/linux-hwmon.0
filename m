Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832263;
	b=cW0S/vLfPedQdJeNmxIab0qQobXOmx7rc6z2YIvO9r5jTQKuodIuCjjogPRGZmo3SF0E
	 /SWx9USzSicvOq8VxmZNzW3cP6KkAsj/FFtYmpjTtZVKrX5NBoK4X1xir8srVPYzt4OST
	 vRI27VFlVUyjFlsUzS+MTScnFlEZIU5jA7519r3HbT8lXpjGsQicBlzLbbKK3RliJ6IwE
	 ykJMxECAwF+jcI1n3j3C5Lz+2m6RdmwUDeD1UTw98RiH/vKSW9hvcaHcm2tvyXx39EJN9
	 Q4jovKRjTafP23mtLJZ0lXYuZ6k+TJopV2DCy/rqjV9FgyMUGYcDmA8b/VS364eY+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832263;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:Date:Message-Id:To:Cc:
	 In-Reply-To:References:X-Mailer;
	bh=287q95iuUgcvXe/5zDqlnXGQmoc/++c6khqKOyYBGX0=;
	b=v083RbRAeXDixFFVKzb8Za2PjoCu1aThqsqPzvmyKMBheMad85wUC9no8z3zRY1b+1Oy
	 93jhj7597ALI4ZyisP7HELjimmWvSwaj33+1MGGlg1RZnmmY6jfuKx9qAcPUqrlufG4Oi
	 NXoCwtXt/RBTHal6NBWrvcuYMdoVh8BiHzt/3B2e/EDJmc++mH2taI4AQKyzXwE/bngzV
	 uvYvoR86QFJwUx4Lxbw3s1L0Z0ZU1n+SMb7e4pVEI2Q/qK7Q+i7CdrKujkYvddYU/1SzT
	 AlQnZelTLPmcWsbYLMLKmEXOe/7P8lG3IFeAhL/n4J1Ei7ypAyOwzGi8E2WJz6jambQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZ7tIVqJ;
	arc=none smtp.remote-ip=95.215.58.163
Received: from out-163.mta1.migadu.com (out-163.mta1.migadu.com [95.215.58.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323EB606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 19:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZ7tIVqJ
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=287q95iuUgcvXe/5zDqlnXGQmoc/++c6khqKOyYBGX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798832260; v=1; x=1799437060;
 b=tZ7tIVqJ4KKNFJhlUIetgQYzqdlhc2tvggdl8vvD4JDUBF8YQ2mepgjSKV3A0hEluLfTkvW0
 dgz5eFr4dVn8C777A8ssL8gTArwMKFHbvvR612VISHZQM6bf4l4aaHn9JlcqkcKK/FsUJttbPUt
 TOlYYcvh5+L7W30dC7t4JeZU=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 08bbfea161fddea7;
	Fri, 01 Jan 2027 19:37:40 +0000
X-Mizu-Trace-ID: 08bbfea161fddea7
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] MAINTAINERS: Add Ximing Zhang as a coretemp reviewer
From: Aveline Noir <aveline.noir@linux.dev>
Date: Sat, 02 Jan 2027 06:34:38 +1100
Message-Id: <179883207821.9784.12227794275032045283.b4-reply@b4>
To: Ximing Zhang <xzhangjr@gmail.com>
Cc: =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, 
 Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
In-Reply-To: <20261226073547.11679-1-xzhangjr@gmail.com>
References: <20261226073547.11679-1-xzhangjr@gmail.com>
X-Mailer: b4 0.16.0

Hi Ximing,

On Sat, 26 Dec 2026 15:35:47 +0800 Ximing Zhang wrote:

> Add me as a reviewer. I can review CPU hotplug and isolation changes
> and test sensor removal and recovery on my Core i7-10510U.

LGTM.

Acked-by: Aveline Noir <aveline.noir@linux.dev>

Thanks,
Aveline Noir

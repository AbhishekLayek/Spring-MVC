package springmvc.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import org.springframework.stereotype.Component;

import springmvc.dto.PilotDto;

@Component
public class PilotDao {
	private EntityManagerFactory emf = Persistence.createEntityManagerFactory("dev");
	private EntityManager em = emf.createEntityManager();
	private EntityTransaction et = em.getTransaction();
	
	public String insert(PilotDto pdto) {
		et.begin();
		em.persist(pdto);
		et.commit();
		return "Pilot Data Inserted";
	}

	public PilotDto findById(String email) {
		return em.find(PilotDto.class, email);
	}

	public String deleteById(String email) {
		PilotDto pdto = em.find(PilotDto.class, email);
		if(pdto != null) {
			et.begin();
			em.remove(pdto);
			et.commit();
			return "Record Deleted";
		}
		else {
			return "Record Not Found";
		}
	}

	public List<PilotDto> findAll() {
		return em.createQuery("select p from PilotDto p").getResultList();
	}

	public String deleteAll() {
		List<PilotDto> list = em.createQuery("select p from PilotDto p").getResultList();
		if(!list.isEmpty() && list != null) {
			for(PilotDto p : list) {
				et.begin();
				em.remove(p);
				et.commit();
			}
			return "All Record Deleted";
		}
		else {
			return "No Record Found";
		}
	}
}
